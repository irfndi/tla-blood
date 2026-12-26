#!/usr/bin/env python3
"""Differential fuzzer: tla-blood vs everystate on small random TLA+ specs.

Every seed builds a small TLA+ model, derives a pure-Python reference explorer from
the same structure, and runs both `tla-blood -json` and `everystate -json`. We compare:

  * verdict (ok vs invariant violation) and the violated invariant name
  * distinct-state count (when both report ok) against each other and the reference
  * trace validity: first state satisfies Init, each step satisfies Next, final state
    violates the reported invariant (checked for both tools)

Shapes:
  arith  - 2-3 integer variables, guarded actions, arithmetic invariants
  func   - a function variable over a small key set, EXCEPT updates, quantifiers
  record - a record variable with field updates (EXCEPT !.field)
  set    - a set variable with union/filter and quantifier guards

Disagreements are saved under <findings>/seed-<n>/ with both JSON outputs; arithmetic
shapes are greedily shrunk while the disagreement persists.
"""
import argparse
import itertools
import json
import os
import random
import subprocess
import sys
import tempfile
from pathlib import Path

# ---------------------------------------------------------------------------
# Value parser for tool traces: ints, strings, bools, sets, functions/records,
# sequences/tuples. Handles both quoted ("a") and bare (a) function keys.
# ---------------------------------------------------------------------------

class ValueParser:
    def __init__(self, text):
        self.s = text
        self.i = 0

    def ws(self):
        while self.i < len(self.s) and self.s[self.i] in ' \t\n\r':
            self.i += 1

    def parse(self):
        self.ws()
        v = self.value()
        return v

    def value(self):
        self.ws()
        c = self.s[self.i] if self.i < len(self.s) else ''
        if c == '{':
            return self.parse_set()
        if c == '[':
            return self.parse_bracket()
        if c == '<' and self.s[self.i:self.i + 2] == '<<':
            return self.parse_tuple()
        if c == '"':
            return self.parse_string()
        if c == '-' or c.isdigit():
            j = self.i
            if self.s[j] == '-':
                j += 1
            while j < len(self.s) and self.s[j].isdigit():
                j += 1
            v = int(self.s[self.i:j])
            self.i = j
            return v
        # bare token (TRUE, FALSE, identifier key)
        j = self.i
        while j < len(self.s) and (self.s[j].isalnum() or self.s[j] in '_'):
            j += 1
        tok = self.s[self.i:j]
        self.i = j
        if tok == 'TRUE':
            return True
        if tok == 'FALSE':
            return False
        return tok

    def parse_string(self):
        self.i += 1
        out = []
        while self.i < len(self.s):
            c = self.s[self.i]
            if c == '\\' and self.i + 1 < len(self.s):
                out.append(self.s[self.i + 1])
                self.i += 2
            elif c == '"':
                self.i += 1
                break
            else:
                out.append(c)
                self.i += 1
        return ''.join(out)

    def parse_set(self):
        self.i += 1
        items = []
        self.ws()
        if self.s[self.i] == '}':
            self.i += 1
            return frozenset()
        while True:
            items.append(self.value())
            self.ws()
            if self.s[self.i] == ',':
                self.i += 1
                continue
            if self.s[self.i] == '}':
                self.i += 1
                break
        return frozenset(items)

    def parse_tuple(self):
        self.i += 2
        items = []
        self.ws()
        if self.s[self.i:self.i + 2] == '>>':
            self.i += 2
            return tuple()
        while True:
            items.append(self.value())
            self.ws()
            if self.s[self.i] == ',':
                self.i += 1
                continue
            if self.s[self.i:self.i + 2] == '>>':
                self.i += 2
                break
        return tuple(items)

    def parse_bracket(self):
        self.i += 1
        out = {}
        self.ws()
        if self.s[self.i] == ']':
            self.i += 1
            return out
        while True:
            k = self.value()
            self.ws()
            if self.s[self.i:self.i + 3] == '|->':
                self.i += 3
            v = self.value()
            out[k] = v
            self.ws()
            if self.s[self.i] == ',':
                self.i += 1
                continue
            if self.s[self.i] == ']':
                self.i += 1
                break
        return out


def parse_state_value(raw):
    try:
        return ValueParser(raw).parse()
    except Exception:
        return raw


# ---------------------------------------------------------------------------
# Generic rich expression evaluator + emitter
#   ('int', n), ('str', s), ('bool', b), ('var', name)
#   ('bin', op, a, b), ('un', op, a)
#   ('opcall', name, [args]), ('app', base, [args]), ('field', base, name)
#   ('except', base, [(path, val)]) with path [('index', expr) | ('field', name)]
#   ('funcconst', [(name, domain)], body), ('setfilter', [(name, domain)], body)
#   ('quant', '\\A'|'\\E', [(name, domain)], body)
#   ('set', [exprs]), ('strset', [strings]), ('range', a, b)
# ---------------------------------------------------------------------------

def ev2(e, state):
    k = e[0]
    if k == 'int':
        return e[1]
    if k == 'str':
        return e[1]
    if k == 'bool':
        return e[1]
    if k == 'var':
        return state[e[1]]
    if k == 'un':
        return not ev2(e[2], state)
    if k == 'bin':
        op = e[1]
        if op == 'and':
            return ev2(e[2], state) and ev2(e[3], state)
        if op == 'or':
            return ev2(e[2], state) or ev2(e[3], state)
        if op == '=>':
            return (not ev2(e[2], state)) or ev2(e[3], state)
        a, b = ev2(e[2], state), ev2(e[3], state)
        if op == '=': return a == b
        if op == '/=': return a != b
        if op == '<': return a < b
        if op == '<=': return a <= b
        if op == '>': return a > b
        if op == '>=': return a >= b
        if op == '+': return a + b
        if op == '-': return a - b
        if op == '*': return a * b
        if op == '\\in': return a in b
        if op == '\\notin': return a not in b
        if op == '\\cup': return a | b
        if op == '\\cap': return a & b
        if op == '\\subseteq': return a <= b
        raise ValueError(op)
    if k == 'opcall':
        raise ValueError("opcall not evaluable directly: " + e[1])
    if k == 'app':
        base = ev2(e[1], state)
        args = [ev2(a, state) for a in e[2]]
        key = args[0] if len(args) == 1 else tuple(args)
        return base[key]
    if k == 'field':
        return ev2(e[1], state)[e[2]]
    if k == 'rec':
        return {name: ev2(val, state) for name, val in e[1]}
    if k == 'if':
        return ev2(e[2], state) if ev2(e[1], state) else ev2(e[3], state)
    if k == 'except':
        base = dict(ev2(e[1], state))
        for path, val in e[2]:
            path_k, path_v = path[0]
            if path_k == 'index':
                key = ev2(path_v, state)
            else:
                key = path_v
            base[key] = ev2(val, state)
        return base
    if k == 'funcconst':
        binders, body = e[1], e[2]
        return _bind_construct(binders, body, state, kind='func')
    if k == 'setfilter':
        binders, body = e[1], e[2]
        return _bind_construct(binders, body, state, kind='filter')
    if k == 'quant':
        kind = e[1]
        binders, body = e[2], e[3]
        vals = list(_bind_envs(binders, state))
        res = [ev2(body, env) for env in vals]
        return all(res) if kind == '\\A' else any(res)
    if k == 'set':
        return frozenset(ev2(x, state) for x in e[1])
    if k == 'strset':
        return frozenset(e[1])
    if k == 'range':
        return frozenset(range(ev2(e[1], state), ev2(e[2], state) + 1))
    raise ValueError(k)


def _bind_envs(binders, state):
    names = [b[0] for b in binders]
    domains = [sorted(ev2(b[1], state), key=lambda x: str(x)) for b in binders]
    for combo in itertools.product(*domains):
        env = dict(state)
        for n, v in zip(names, combo):
            env[n] = v
        yield env


def _bind_construct(binders, body, state, kind):
    if kind == 'func':
        return {env[binders[0][0]]: ev2(body, env) for env in _bind_envs(binders, state)}
    # filter: keep values bound by the first binder where the body holds
    out = []
    for env in _bind_envs(binders, state):
        if ev2(body, env):
            out.append(env[binders[0][0]])
    return frozenset(out)


def emit2(e):
    k = e[0]
    if k == 'int': return str(e[1])
    if k == 'str': return '"' + e[1] + '"'
    if k == 'bool': return 'TRUE' if e[1] else 'FALSE'
    if k == 'var': return e[1]
    if k == 'prime': return e[1] + "'"
    if k == 'un': return f"~({emit2(e[2])})"
    if k == 'bin':
        op, a, b = e[1], emit2(e[2]), emit2(e[3])
        if op == 'and': return f"({a} /\\ {b})"
        if op == 'or': return f"({a} \\/ {b})"
        if op == '=>': return f"({a} => {b})"
        return f"({a} {op} {b})"
    if k == 'opcall':
        return f"{e[1]}(" + ", ".join(emit2(a) for a in e[2]) + ")"
    if k == 'app':
        return f"{emit2(e[1])}[" + ", ".join(emit2(a) for a in e[2]) + "]"
    if k == 'field':
        return f"{emit2(e[1])}.{e[2]}"
    if k == 'rec':
        return "[" + ", ".join(f"{name} |-> {emit2(val)}" for name, val in e[1]) + "]"
    if k == 'if':
        return f"(IF {emit2(e[1])} THEN {emit2(e[2])} ELSE {emit2(e[3])})"
    if k == 'except':
        base = emit2(e[1])
        ups = []
        for path, val in e[2]:
            pk, pv = path[0]
            if pk == 'index':
                ups.append(f"![{emit2(pv)}] = {emit2(val)}")
            else:
                ups.append(f"!.{pv} = {emit2(val)}")
        return f"[{base} EXCEPT " + ", ".join(ups) + "]"
    if k == 'funcconst':
        binders = ", ".join(f"{n} \\in {emit2(d)}" for n, d in e[1])
        return f"[{binders} |-> {emit2(e[2])}]"
    if k == 'setfilter':
        binders = ", ".join(f"{n} \\in {emit2(d)}" for n, d in e[1])
        return f"{{{binders} : {emit2(e[2])}}}"
    if k == 'quant':
        binders = ", ".join(f"{n} \\in {emit2(d)}" for n, d in e[2])
        return f"({e[1]} {binders} : {emit2(e[3])})"
    if k == 'set':
        return "{" + ", ".join(emit2(x) for x in e[1]) + "}"
    if k == 'strset':
        return "{" + ", ".join('"' + s + '"' for s in e[1]) + "}"
    if k == 'range':
        return f"({emit2(e[1])}..{emit2(e[2])})"
    raise ValueError(k)


# ---------------------------------------------------------------------------
# Model shape: arith (legacy helpers)
# ---------------------------------------------------------------------------

def ev(e, state):
    k = e[0]
    if k == 'int':
        return e[1]
    if k == 'var':
        return state[e[1]]
    if k == 'un':
        return not ev(e[2], state)
    if k == 'bin':
        op, a, b = e[1], ev(e[2], state), ev(e[3], state)
        if op == 'and': return a and b
        if op == 'or': return a or b
        if op == '=>': return (not a) or b
        if op == '<=>': return a == b
        if op == '=': return a == b
        if op == '/=': return a != b
        if op == '<': return a < b
        if op == '<=': return a <= b
        if op == '>': return a > b
        if op == '>=': return a >= b
        if op == '+': return a + b
        if op == '-': return a - b
        if op == '*': return a * b
        if op == '\\in': return a in b
        if op == '\\notin': return a not in b
        raise ValueError(op)
    if k == 'if':
        return ev(e[2], state) if ev(e[1], state) else ev(e[3], state)
    if k == 'set':
        return set(e[1])
    raise ValueError(k)


def emit(e):
    k = e[0]
    if k == 'int': return str(e[1])
    if k == 'var': return e[1]
    if k == 'un': return f"~({emit(e[2])})"
    if k == 'bin':
        op, a, b = e[1], emit(e[2]), emit(e[3])
        if op == 'and': return f"({a} /\\ {b})"
        if op == 'or': return f"({a} \\/ {b})"
        if op == '=>': return f"({a} => {b})"
        return f"({a} {op} {b})"
    if k == 'if':
        return f"(IF {emit(e[1])} THEN {emit(e[2])} ELSE {emit(e[3])})"
    if k == 'set':
        return "{" + ", ".join(str(v) for v in e[1]) + "}"
    raise ValueError(k)


def gen_arith(seed):
    rng = random.Random(seed)
    nvars = 2 if rng.random() < 0.8 else 3
    names = ['x', 'y'] if nvars == 2 else ['x', 'y', 'z']
    K = rng.choice([2, 2, 3])

    def lit():
        return ('int', rng.randint(0, K))

    def cap_inc(var):
        return ('if', ('bin', '<', ('var', var), ('int', K)),
                ('bin', '+', ('var', var), ('int', 1)), ('int', 0))

    def cap_dec(var):
        return ('if', ('bin', '>', ('var', var), ('int', 0)),
                ('bin', '-', ('var', var), ('int', 1)), ('int', K))

    def mod_sum(a, b):
        return ('if', ('bin', '<=', ('var', a), ('bin', '-', ('int', K), ('var', b))),
                ('bin', '+', ('var', a), ('var', b)), ('int', 0))

    def update_for(var):
        other = rng.choice([v for v in names if v != var])
        choice = rng.randrange(8)
        if choice == 0: return ('var', other)
        if choice == 1: return lit()
        if choice == 2: return cap_inc(var)
        if choice == 3: return cap_dec(var)
        if choice == 4: return cap_inc(other)
        if choice == 5: return mod_sum(var, other)
        if choice == 6:
            return ('if', ('bin', '=', ('var', other), ('int', 0)), lit(), ('var', other))
        return ('if', ('bin', '<', ('var', var), ('int', K)), cap_inc(other), cap_dec(other))

    def guard(depth=0):
        v = rng.choice(names)
        other = rng.choice([n for n in names if n != v])
        kinds = [
            lambda: ('bin', '=', ('var', v), ('var', v)),
            lambda: ('bin', '<', ('var', v), ('int', rng.randint(1, K))),
            lambda: ('bin', '>', ('var', v), ('int', rng.randint(0, K - 1))),
            lambda: ('bin', '=', ('var', v), ('int', rng.randint(0, K))),
            lambda: ('bin', '/=', ('var', v), ('int', rng.randint(0, K))),
            lambda: ('bin', '<=', ('var', v), ('var', other)),
            lambda: ('bin', '/=', ('var', v), ('var', other)),
            lambda: ('bin', '<=', ('bin', '+', ('var', v), ('var', other)), ('int', rng.randint(1, 2 * K))),
            lambda: ('bin', '=', ('var', v), ('var', other)),
        ]
        g = rng.choice(kinds)()
        if depth < 1 and rng.random() < 0.35:
            g2 = guard(depth + 1)
            return ('bin', rng.choice(['and', 'or']), g, g2)
        return g

    actions = []
    for i in range(rng.randint(1, 3)):
        actions.append({'guard': guard(), 'updates': {v: update_for(v) for v in names}})

    init_states = [{v: rng.randint(0, K) for v in names}]
    if rng.random() < 0.35:
        s2 = {v: rng.randint(0, K) for v in names}
        if s2 != init_states[0]:
            init_states.append(s2)

    v = rng.choice(names)
    other = rng.choice([n for n in names if n != v])

    def basic_inv():
        c = rng.randrange(8)
        if c == 0: return ('bin', '<=', ('var', v), ('int', K))
        if c == 1: return ('bin', '<', ('var', v), ('int', rng.randint(1, K)))
        if c == 2: return ('bin', '/=', ('var', v), ('var', other))
        if c == 3: return ('bin', '<=', ('bin', '+', ('var', v), ('var', other)), ('int', rng.randint(1, 2 * K)))
        if c == 4: return ('bin', '/=', ('bin', '+', ('var', v), ('var', other)), ('int', rng.randint(1, 2 * K)))
        if c == 5: return ('un', '~', ('bin', 'and', ('bin', '=', ('var', v), ('int', rng.randint(0, K))),
                          ('bin', '=', ('var', other), ('int', rng.randint(0, K)))))
        if c == 6: return ('bin', '=>', ('bin', '=', ('var', v), ('int', K)),
                          ('bin', '<=', ('var', other), ('int', rng.randint(0, K))))
        return ('bin', '<=', ('bin', '+', ('var', v), ('int', rng.randint(0, 2))), ('int', K + 1))

    invs = [('Inv', basic_inv())]
    if rng.random() < 0.2:
        invs.append(('Inv2', basic_inv()))

    return {'seed': seed, 'shape': 'arith', 'K': K, 'vars': names, 'init_states': init_states,
            'actions': actions, 'invariants': invs}


def arith_to_tla(m):
    vars_ = m['vars']
    lines = [f"---- MODULE Fuzz{m['seed']} ----", "EXTENDS Naturals", "VARIABLES " + ", ".join(vars_), ""]
    init_terms = [" /\\ ".join(f"({v} = {st[v]})" for v in vars_) for st in m['init_states']]
    lines.append("Init == " + " \\/ ".join(f"({t})" for t in init_terms))
    lines.append("")
    act_names = []
    for i, a in enumerate(m['actions']):
        name = f"Act{i + 1}"
        act_names.append(name)
        terms = [emit(a['guard'])] + [f"({v}' = {emit(a['updates'][v])})" for v in vars_]
        lines.append(f"{name} == " + " /\\ ".join(f"({t})" for t in terms))
    lines.append("Next == " + " \\/ ".join(act_names))
    lines.append("")
    for name, e in m['invariants']:
        lines.append(f"{name} == {emit(e)}")
    lines.append("====")
    return "\n".join(lines) + "\n"


def arith_to_cfg(m):
    out = ["INIT Init", "NEXT Next", "CHECK_DEADLOCK FALSE"]
    out += [f"INVARIANT {name}" for name, _ in m['invariants']]
    return "\n".join(out) + "\n"


def arith_ref(m):
    vars_ = m['vars']
    inits = [tuple(st[v] for v in vars_) for st in m['init_states']]
    invs = m['invariants']

    def check_inv(t):
        st = dict(zip(vars_, t))
        return [name for name, e in invs if not ev(e, st)]

    def succs(t):
        st = dict(zip(vars_, t))
        out = []
        seen = set()
        for a in m['actions']:
            if ev(a['guard'], st):
                ns = tuple(ev(a['updates'][v], st) for v in vars_)
                if ns not in seen:
                    seen.add(ns)
                    out.append(ns)
        return out

    queue, seen, all_states = [], {}, []
    for s in inits:
        if s not in seen:
            seen[s] = 0
            queue.append(s)
            all_states.append(s)
    head = 0
    while head < len(queue):
        cur = queue[head]
        head += 1
        for ns in succs(cur):
            if ns not in seen:
                seen[ns] = 0
                queue.append(ns)
                all_states.append(ns)
    violated = sorted({name for s in seen for name in check_inv(s)})
    return set(seen.keys()), violated


def arith_validate_trace(m, trace, reported_inv):
    vars_ = m['vars']
    if not isinstance(trace, list) or len(trace) == 0:
        return False, "empty trace"
    states = []
    for i, entry in enumerate(trace):
        raw = entry.get('state', entry)
        if any(v not in raw for v in vars_):
            return False, f"state {i} missing variables"
        states.append({v: parse_state_value(raw[v]) if not isinstance(raw[v], int) else raw[v] for v in vars_})
    inits = [dict(zip(vars_, st)) for st in [tuple(init[v] for v in vars_) for init in m['init_states']]]
    if states[0] not in inits:
        return False, f"first state {states[0]} does not satisfy Init"
    for i in range(1, len(states)):
        ok = False
        for a in m['actions']:
            if ev(a['guard'], states[i - 1]):
                nxt = {v: ev(a['updates'][v], states[i - 1]) for v in vars_}
                if nxt == states[i]:
                    ok = True
                    break
        if not ok:
            return False, f"transition {i - 1}->{i} does not satisfy Next"
    inv_expr = dict(m['invariants']).get(reported_inv)
    if inv_expr is None:
        return False, f"reported invariant {reported_inv} does not exist"
    if ev(inv_expr, states[-1]):
        return False, f"final state satisfies {reported_inv}"
    return True, "ok"


# ---------------------------------------------------------------------------
# Rich shapes: func, record, set
# ---------------------------------------------------------------------------

def gen_func(seed):
    rng = random.Random(seed * 7919 + 11)
    keys = ['a', 'b'] if rng.random() < 0.75 else ['a', 'b', 'c']
    K = rng.choice([2, 2, 3])
    Keys = ('strset', keys)
    use_n = rng.random() < 0.6
    vars_ = ['q', 'n'] if use_n else ['q']

    def qkey(k):
        return ('app', ('var', 'q'), [('str', k)])

    def qk():
        return ('app', ('var', 'q'), [('var', 'k')])

    def cap(v_expr, base=0):
        return ('if', ('bin', '<', v_expr, ('int', K)), ('bin', '+', v_expr, ('int', 1)), ('int', base))

    init_env = {'k': keys[0]}
    init_v = rng.randint(0, K)
    inits = [('bin', '=', ('var', 'q'), ('funcconst', [('k', Keys)], ('int', init_v)))]
    if use_n:
        inits.append(('bin', '=', ('var', 'n'), ('int', rng.randint(0, K))))
    init_expr = inits[0]
    for extra in inits[1:]:
        init_expr = ('bin', 'and', init_expr, extra)

    acts = []
    n_args = rng.randint(1, 2)
    for ai in range(n_args):
        g_choice = rng.randrange(7)
        if g_choice == 0:
            g = ('bin', '<', qk(), ('int', K))
        elif g_choice == 1:
            g = ('bin', '=', qk(), ('int', rng.randint(0, K)))
        elif g_choice == 2:
            g = ('bin', '/=', qk(), ('int', rng.randint(0, K)))
        elif g_choice == 3:
            g = ('bin', '=', ('var', 'k'), ('str', rng.choice(keys)))
        elif g_choice == 4 and use_n:
            g = ('bin', '<', ('var', 'n'), ('int', rng.randint(1, K)))
        elif g_choice == 5:
            g = ('bin', '<=', qk(), ('var', 'n')) if use_n else ('bin', '>', qk(), ('int', 0))
        else:
            g = ('bin', 'or', ('bin', '<', qk(), ('int', K)), ('bin', '=', ('var', 'k'), ('str', keys[0])))

        upd_choice = rng.randrange(5)
        if upd_choice == 0:
            newv = cap(qk())
        elif upd_choice == 1:
            newv = ('int', rng.randint(0, K))
        elif upd_choice == 2:
            newv = ('bin', '-', ('int', K), qk())
        elif upd_choice == 3:
            other = rng.choice([x for x in keys if x != 'k'])
            newv = qkey(other)
        else:
            newv = ('if', ('bin', '=', ('var', 'k'), ('str', keys[0])), cap(qkey(keys[-1])), ('var', 'n') if use_n else ('int', 0))

        q_assign = ('bin', '=', ('prime', 'q'), ('except', ('var', 'q'), [([('index', ('var', 'k'))], newv)]))
        if use_n:
            n_choice = rng.randrange(4)
            if n_choice == 0:
                nv = ('var', 'n')
            elif n_choice == 1:
                nv = cap(('var', 'n'))
            elif n_choice == 2:
                nv = qk()
            else:
                nv = ('int', rng.randint(0, K))
            n_assign = ('bin', '=', ('prime', 'n'), nv)
            body = ('bin', 'and', g, ('bin', 'and', q_assign, n_assign))
        else:
            body = ('bin', 'and', g, q_assign)
        acts.append((f"Act{ai + 1}", body))

    inv_choice = rng.randrange(8)
    qf = ('funcconst', [('k', Keys)], ('int', 0))
    if inv_choice == 0:
        inv = ('quant', '\\A', [('k', Keys)], ('bin', '<=', qk(), ('int', K)))
    elif inv_choice == 1:
        inv = ('quant', '\\A', [('k', Keys)], ('bin', '<=', qk(), ('var', 'n'))) if use_n else ('quant', '\\E', [('k', Keys)], ('bin', '=', qk(), ('int', K)))
    elif inv_choice == 2:
        inv = ('quant', '\\E', [('k', Keys)], ('bin', '=', qk(), ('int', K)))
    elif inv_choice == 3:
        inv = ('quant', '\\A', [('k', Keys)], ('quant', '\\E', [('j', Keys)], ('bin', '<=', qk(), ('app', ('var', 'q'), [('var', 'j')]))))
    elif inv_choice == 4:
        inv = ('bin', '/=', ('setfilter', [('k', Keys)], ('bin', '>', qk(), ('int', 0))), Keys)
    elif inv_choice == 5:
        inv = ('bin', '<=', ('var', 'n'), ('int', K)) if use_n else ('bin', '<=', qkey(keys[0]), ('int', K - 1))
    elif inv_choice == 6:
        inv = ('bin', '=>', ('bin', '=', qkey(keys[0]), ('int', K)), ('bin', '<=', ('app', ('var', 'q'), [('str', keys[-1])]), ('int', 1)))
    else:
        inv = ('bin', '<=', ('bin', '+', qkey(keys[0]), ('app', ('var', 'q'), [('str', keys[-1])])), ('int', 2 * K))

    invs = [('Inv', inv)]
    if rng.random() < 0.15:
        invs.append(('Inv2', ('bin', '/=', ('var', 'n'), ('int', 0)) if use_n else ('quant', '\\A', [('k', Keys)], ('bin', '<=', qk(), ('int', K)))))

    lines = [f"---- MODULE Fuzz{seed} ----", "EXTENDS Naturals", "Keys == " + emit2(Keys),
             "VARIABLES " + ", ".join(vars_), "", "Init == " + emit2(init_expr), ""]
    for name, body in acts:
        lines.append(f"{name}(k) == {emit2(body)}")
    next_body = " \\/ ".join(f"{name}(k)" for name, _ in acts)
    lines.append(f"Next == (\\E k \\in Keys : {next_body})")
    lines.append("")
    for name, e in invs:
        lines.append(f"{name} == {emit2(e)}")
    lines.append("====")
    tla = "\n".join(lines) + "\n"
    cfg = "INIT Init\nNEXT Next\nCHECK_DEADLOCK FALSE\n" + "\n".join(f"INVARIANT {n}" for n, _ in invs) + "\n"

    model = {'seed': seed, 'shape': 'func', 'vars': vars_, 'tla': tla, 'cfg': cfg,
             'keys': keys, 'K': K, 'inits': [init_expr], 'acts': acts, 'invs': invs,
             'use_n': use_n, 'Keys_domain': frozenset(keys)}
    return model


def gen_record(seed):
    rng = random.Random(seed * 104729 + 3)
    K = rng.choice([2, 2, 3])
    vars_ = ['r']
    va, vb = rng.randint(0, K), rng.randint(0, K)
    rec = lambda a, b: {'a': a, 'b': b}
    init1 = ('bin', '=', ('var', 'r'), ('except', ('except', ('var', 'r'), [([('field', 'a')], ('int', va))]), [([('field', 'b')], ('int', vb))]))
    # simpler record literal is not an AST node; use ('rec', [(name, expr)])
    init1 = ('bin', '=', ('var', 'r'), ('rec', [('a', ('int', va)), ('b', ('int', vb))]))

    acts = []
    # emit helper: record literal node needs support
    def rec_expr(e):
        return e

    a = lambda: ('field', ('var', 'r'), 'a')
    b = lambda: ('field', ('var', 'r'), 'b')

    act_defs = [
        (('bin', '<', a(), ('int', K)), ('except', ('var', 'r'), [([('field', 'a')], ('bin', '+', a(), ('int', 1)))])),
        (('bin', '>', b(), ('int', 0)), ('except', ('var', 'r'), [([('field', 'b')], ('bin', '-', b(), ('int', 1)))])),
        (('bin', '=', ('var', 'r'), ('var', 'r')), ('except', ('var', 'r'), [([('field', 'a')], ('int', 0)), ([('field', 'b')], b())])),
        (('bin', '=', a(), b()), ('except', ('var', 'r'), [([('field', 'a')], ('bin', '+', a(), ('int', 1))), ([('field', 'b')], ('int', 0))])),
        (('bin', '/=', a(), b()), ('except', ('var', 'r'), [([('field', 'b')], ('if', ('bin', '<', b(), ('int', K)), ('bin', '+', b(), ('int', 1)), ('int', 0)))])),
    ]
    chosen = rng.sample(act_defs, rng.randint(1, 3))
    for i, (g, up) in enumerate(chosen):
        acts.append((f"Act{i + 1}", ('bin', 'and', g, ('bin', '=', ('prime', 'r'), up))))
    inv_choice = rng.randrange(7)
    if inv_choice == 0:
        inv = ('bin', '<=', ('bin', '+', a(), b()), ('int', rng.randint(1, 2 * K)))
    elif inv_choice == 1:
        inv = ('bin', '/=', a(), b())
    elif inv_choice == 2:
        inv = ('bin', '<=', a(), ('int', K))
    elif inv_choice == 3:
        inv = ('bin', '=>', ('bin', '=', a(), ('int', K)), ('bin', '<=', b(), ('int', 1)))
    elif inv_choice == 4:
        inv = ('un', '~', ('bin', 'and', ('bin', '=', a(), ('int', 1)), ('bin', '=', b(), ('int', 1))))
    elif inv_choice == 5:
        inv = ('bin', '<=', ('bin', '-', a(), b()), ('int', 1))
    else:
        inv = ('bin', '<=', ('bin', '+', a(), b()), ('int', K + 1))
    invs = [('Inv', inv)]
    if rng.random() < 0.15:
        invs.append(('Inv2', ('bin', '/=', b(), ('int', 0))))

    lines = [f"---- MODULE Fuzz{seed} ----", "EXTENDS Naturals", "VARIABLES r", "",
             "Init == " + emit2(init1), ""]
    for name, body in acts:
        lines.append(f"{name} == {emit2(body)}")
    lines.append("Next == " + " \\/ ".join(name for name, _ in acts))
    lines.append("")
    for name, e in invs:
        lines.append(f"{name} == {emit2(e)}")
    lines.append("====")
    tla = "\n".join(lines) + "\n"
    cfg = "INIT Init\nNEXT Next\nCHECK_DEADLOCK FALSE\n" + "\n".join(f"INVARIANT {n}" for n, _ in invs) + "\n"
    return {'seed': seed, 'shape': 'record', 'vars': vars_, 'tla': tla, 'cfg': cfg,
            'K': K, 'inits': [init1], 'acts': acts, 'invs': invs}


def gen_set(seed):
    rng = random.Random(seed * 1299709 + 5)
    K = rng.choice([2, 2, 3])
    vars_ = ['s']
    c0 = rng.choice([0, 1])
    init = ('bin', '=', ('var', 's'), ('set', [('int', c0)]))
    elem = lambda: ('var', 'e')
    member = ('bin', '\\in', elem(), ('var', 's'))
    notmember = ('bin', '\\notin', elem(), ('var', 's'))
    add_body = ('bin', 'and', notmember, ('bin', '=', ('prime', 's'), ('bin', '\\cup', ('var', 's'), ('set', [elem()]))))
    # filter with bound variable e2
    filt = ('setfilter', [('x', ('var', 's'))], ('bin', '/=', ('var', 'x'), elem()))
    rem_body = ('bin', 'and', member, ('bin', '=', ('prime', 's'), filt))
    include_add = rng.random() < 0.75
    include_remove = rng.random() < 0.75
    if not include_add and not include_remove:
        include_add = True
    acts = []
    active_names = []
    lines = [f"---- MODULE Fuzz{seed} ----", "EXTENDS Naturals", "VARIABLES s", "",
             "Init == " + emit2(init), ""]
    if include_add:
        acts.append(('Add', add_body))
        active_names.append("Add(e)")
        lines.append(f"Add(e) == {emit2(add_body)}")
    if include_remove:
        acts.append(('Remove', rem_body))
        active_names.append("Remove(e)")
        lines.append(f"Remove(e) == {emit2(rem_body)}")
    body = " \\/ ".join(active_names)
    lines.append(f"Next == (\\E e \\in 0..{K} : {body})")
    inv_choice = rng.randrange(6)
    if inv_choice == 0:
        inv = ('bin', '/=', ('var', 's'), ('set', [('int', x) for x in range(K + 1)]))
    elif inv_choice == 1:
        inv = ('quant', '\\A', [('e', ('range', ('int', 0), ('int', K)))], ('bin', '\\in', ('var', 'e'), ('var', 's')))
    elif inv_choice == 2:
        inv = ('bin', '=>', ('bin', '\\in', ('int', 0), ('var', 's')), ('bin', '\\in', ('int', 1), ('var', 's')))
    elif inv_choice == 3:
        inv = ('bin', '\\subseteq', ('var', 's'), ('range', ('int', 0), ('int', K)))
    elif inv_choice == 4:
        inv = ('bin', '/=', ('setfilter', [('x', ('var', 's'))], ('bin', '=', ('var', 'x'), ('int', K))), ('set', []))
    else:
        inv = ('quant', '\\E', [('e', ('range', ('int', 0), ('int', K)))], ('bin', '\\in', ('var', 'e'), ('var', 's')))
    invs = [('Inv', inv)]
    lines.append("")
    lines.append(f"Inv == {emit2(inv)}")
    lines.append("====")
    tla = "\n".join(lines) + "\n"
    cfg = "INIT Init\nNEXT Next\nCHECK_DEADLOCK FALSE\nINVARIANT Inv\n"
    return {'seed': seed, 'shape': 'set', 'vars': vars_, 'tla': tla, 'cfg': cfg,
            'K': K, 'inits': [init], 'acts': acts, 'invs': invs}


def rich_model(seed):
    r = seed % 10
    if r < 6:
        return gen_func(seed)
    if r < 8:
        return gen_record(seed)
    return gen_set(seed)


def rich_tla(m):
    return m['tla']


def rich_cfg(m):
    return m['cfg']


def action_enabled(body, env):
    def split(e):
        if e[0] == 'bin' and e[1] == 'and':
            return split(e[2]) + split(e[3])
        return [e]
    for part in split(body):
        if part[0] == 'bin' and part[1] == '=' and part[2][0] == 'prime':
            continue
        if not ev2(part, env):
            return False
    return True


def rich_ref(m):
    """Reference explorer for rich shapes by explicit enumeration of the state space."""
    from collections import deque
    shape = m['shape']
    invs = m['invs']

    def split_and(e):
        if e[0] == 'bin' and e[1] == 'and':
            return split_and(e[2]) + split_and(e[3])
        return [e]

    def check_inv(st):
        return [name for name, e in invs if not ev2(e, st)]

    if shape == 'func':
        keys = m['keys']
        K = m['K']
        dom = sorted(keys)
        states = []
        for vals in itertools.product(range(K + 1), repeat=len(dom)):
            base = {'q': {k: v for k, v in zip(dom, vals)}}
            if m['use_n']:
                for nv in range(K + 1):
                    states.append({**base, 'n': nv})
            else:
                states.append(base)
        inits = [st for st in states if _eval_init_rich(m, st)]

        def canon(st):
            return (tuple(sorted(st['q'].items())), st.get('n', 0))

        def succs(st):
            out = []
            for k in dom:
                env = dict(st)
                env['k'] = k
                for name, body in m['acts']:
                    if action_enabled(body, env):
                        ns = {v: _assigned(v, body, env) for v in m['vars']}
                        out.append(ns)
            return out

        seen = {}
        q = deque()
        for st in inits:
            c = canon(st)
            if c not in seen:
                seen[c] = st
                q.append(st)
        while q:
            st = q.popleft()
            for ns in succs(st):
                c = canon(ns)
                if c not in seen:
                    seen[c] = ns
                    q.append(ns)
        violated = sorted({name for st in seen.values() for name in check_inv(st)})
        return set(seen.keys()), violated

    if shape == 'record':
        K = m['K']
        inits_expr = m['inits'][0]
        inits = [{'r': {'a': a, 'b': b}} for a in range(K + 1) for b in range(K + 1)
                 if ev2(inits_expr, {'r': {'a': a, 'b': b}})]
        seen = {}
        q = deque()
        for st in inits:
            c = (st['r']['a'], st['r']['b'])
            if c not in seen:
                seen[c] = st
                q.append(st)
        while q:
            st = q.popleft()
            for name, body in m['acts']:
                if action_enabled(body, st):
                    nxt = _assigned('r', body, st)
                    c = (nxt['a'], nxt['b'])
                    if c not in seen:
                        ns = {'r': nxt}
                        seen[c] = ns
                        q.append(ns)
        violated = sorted({name for st in seen.values() for name in check_inv(st)})
        return set(seen.keys()), violated

    # set
    K = m['K']
    inits_expr = m['inits'][0]
    all_sets = [frozenset(c) for n in range(K + 2) for c in itertools.combinations(range(K + 1), n)]
    inits = [{'s': s} for s in all_sets if ev2(inits_expr, {'s': s})]
    seen = {}
    q = deque()
    for st in inits:
        c = st['s']
        if c not in seen:
            seen[c] = st
            q.append(st)
    while q:
        st = q.popleft()
        for e in range(K + 1):
            env = {'s': st['s'], 'e': e}
            for name, body in m['acts']:
                if action_enabled(body, env):
                    ns = _assigned('s', body, env)
                    if ns not in seen:
                        newst = {'s': ns}
                        seen[ns] = newst
                        q.append(newst)
    violated = sorted({name for st in seen.values() for name in check_inv(st)})
    return set(seen.keys()), violated


def _eval_init_rich(m, st):
    # Init == (q = [k \in Keys |-> v]) /\ (n = c)
    keys = m['keys']
    K = m['K']
    parts = []
    expr = m['inits'][0]
    def split(e):
        if e[0] == 'bin' and e[1] == 'and':
            return split(e[2]) + split(e[3])
        return [e]
    for part in split(expr):
        # part is (v = expr)
        if part[1] != '=':
            continue
        lhs, rhs = part[2], part[3]
        if lhs[0] == 'var' and lhs[1] == 'q':
            if rhs[0] == 'funcconst' and rhs[2][0] == 'int':
                v = rhs[2][1]
                if any(st['q'][k] != v for k in keys):
                    return False
            else:
                return False
        elif lhs[0] == 'var' and lhs[1] == 'n':
            if rhs[0] == 'int':
                if st.get('n') != rhs[1]:
                    return False
            else:
                return False
    return True


def _assigned(v, body, env):
    # body is (guard /\ (v' = expr) [/\ ...]) — find conjunct assigning v and evaluate
    parts = []
    def split(e):
        if e[0] == 'bin' and e[1] == 'and':
            return split(e[2]) + split(e[3])
        return [e]
    for part in split(body):
        if part[0] == 'bin' and part[1] == '=':
            if part[2][0] == 'prime' and part[2][1] == v:
                return ev2(part[3], env)
    return env[v]


def rich_validate_trace(m, trace, reported_inv):
    """Validate via structural replay: check first state satisfies Init, last violates inv.

    For rich shapes the tool traces are replayed through an explicit Python transition
    relation derived from the generated model.
    """
    vars_ = m['vars']
    if not isinstance(trace, list) or len(trace) == 0:
        return False, "empty trace"
    states = []
    for i, entry in enumerate(trace):
        raw = entry.get('state', entry)
        if any(v not in raw for v in vars_):
            return False, f"state {i} missing variables"
        st = {v: parse_state_value(raw[v]) if not isinstance(raw[v], (int, dict, frozenset)) else raw[v]
              for v in vars_}
        states.append(st)

    # init check
    init_expr = m['inits'][0]
    try:
        if not ev2(init_expr, states[0]):
            return False, "first state does not satisfy Init"
    except Exception as e:
        return False, f"could not evaluate Init on first state: {e}"

    # transition check
    for i in range(1, len(states)):
        prev, cur = states[i - 1], states[i]
        ok = False
        for name, body in m['acts']:
            for k in ([None] if m['shape'] != 'func' else m['keys']):
                for e_val in ([None] if m['shape'] != 'set' else range(m['K'] + 1)):
                    env = dict(prev)
                    if m['shape'] == 'func':
                        env['k'] = k
                    if m['shape'] == 'set':
                        env['e'] = e_val
                    if body[0] == 'bin' and body[1] == 'and':
                        if action_enabled(body, env):
                            # derive next values for module vars
                            nxt = {}
                            for v in vars_:
                                nxt[v] = _assigned(v, body, env)
                            if nxt == cur:
                                ok = True
                                break
                if ok:
                    break
            if ok:
                break
        if not ok:
            return False, f"transition {i - 1}->{i} does not satisfy Next"

    # final invariant check
    inv_expr = dict(m['invs']).get(reported_inv)
    if inv_expr is None:
        return False, f"reported invariant {reported_inv} does not exist"
    if ev2(inv_expr, states[-1]):
        return False, f"final state satisfies {reported_inv}"
    return True, "ok"


# ---------------------------------------------------------------------------
# Model interface
# ---------------------------------------------------------------------------

def gen_model(seed):
    r = seed % 10
    if r < 3:
        m = gen_arith(seed)
        m['tla'] = arith_to_tla(m)
        m['cfg'] = arith_to_cfg(m)
        return m
    return rich_model(seed)


def ref_explore(m):
    if m['shape'] == 'arith':
        return arith_ref(m)
    return rich_ref(m)


def validate_trace(m, trace, reported_inv):
    if m['shape'] == 'arith':
        return arith_validate_trace(m, trace, reported_inv)
    return rich_validate_trace(m, trace, reported_inv)


# ---------------------------------------------------------------------------
# Running the tools
# ---------------------------------------------------------------------------

def run_tool(args, timeout=15):
    try:
        p = subprocess.run(args, capture_output=True, text=True, timeout=timeout)
        return p.returncode, p.stdout, p.stderr
    except subprocess.TimeoutExpired:
        return -1, "", "TIMEOUT"
    except FileNotFoundError as e:
        return -2, "", str(e)


def run_case(m, workdir, tla_blood, everystate):
    d = Path(tempfile.mkdtemp(prefix=f"case-{m['seed']}-", dir=str(workdir)))
    spec = d / f"Fuzz{m['seed']}.tla"
    cfg = d / f"Fuzz{m['seed']}.cfg"
    spec.write_text(m['tla'])
    cfg.write_text(m['cfg'])

    tb_code, tb_out, tb_err = run_tool([tla_blood, str(spec), '-json'])
    ev_code, ev_out, ev_err = run_tool([everystate, str(spec), '-json', '-deadlock', '-config', str(cfg)])

    def parse_json(out):
        out = out.strip()
        if not out:
            return None
        try:
            return json.loads(out.splitlines()[-1])
        except Exception:
            return None

    tb = parse_json(tb_out)
    ev = parse_json(ev_out)
    result = {'seed': m['seed'], 'shape': m['shape'], 'tb_code': tb_code, 'ev_code': ev_code,
              'tb': tb, 'ev': ev, 'tb_err': tb_err.strip()[:300], 'ev_err': ev_err.strip()[:300],
              'mismatches': []}

    if tb is None or ev is None:
        result['mismatches'].append(
            f"unparseable output tb={tb is not None} ev={ev is not None} "
            f"(tb_err={tb_err.strip()[:120]!r}, ev_err={ev_err.strip()[:120]!r})")
        return result

    try:
        reachable, ref_violated = ref_explore(m)
        ref_count = len(reachable)
    except Exception as exc:
        reachable, ref_violated, ref_count = None, None, None
        result['ref_error'] = str(exc)

    result['ref_violated'] = ref_violated
    result['ref_distinct'] = ref_count

    tb_status = 'invariant' if str(tb.get('status', '')).startswith('invariant') else ('ok' if tb.get('status') == 'ok' else tb.get('status'))
    ev_status = 'invariant' if str(ev.get('status', '')).startswith('invariant') else ('ok' if ev.get('status') == 'ok' else ev.get('status'))

    if tb_status != ev_status:
        result['mismatches'].append(f"verdict differs: tla-blood={tb_status} everystate={ev_status}")
    elif tb_status == 'ok':
        if tb.get('distinct') != ev.get('distinct'):
            result['mismatches'].append(f"distinct differs: tla-blood={tb.get('distinct')} everystate={ev.get('distinct')}")
        if ref_count is not None:
            if tb.get('distinct') != ref_count:
                result['mismatches'].append(f"tla-blood distinct {tb.get('distinct')} != python {ref_count}")
            if ev.get('distinct') != ref_count:
                result['mismatches'].append(f"everystate distinct {ev.get('distinct')} != python {ref_count}")
            if ref_violated:
                result['mismatches'].append(f"reference sees violation of {ref_violated} but both tools say ok")
    else:
        tb_inv = tb.get('name')
        ev_inv = ev.get('name')
        if tb_inv != ev_inv:
            if ref_violated is not None:
                ok = (tb_inv in ref_violated and ev_inv in ref_violated)
                if not ok:
                    result['mismatches'].append(f"violated invariant differs: tla-blood={tb_inv} everystate={ev_inv}")
        if ref_violated is not None:
            if tb_inv not in ref_violated:
                result['mismatches'].append(f"tla-blood reported {tb_inv} but reference violations are {ref_violated}")
            if ev_inv not in ref_violated:
                result['mismatches'].append(f"everystate reported {ev_inv} but reference violations are {ref_violated}")
        tv_ok, tv_msg = validate_trace(m, tb.get('trace'), tb_inv)
        if not tv_ok:
            result['mismatches'].append(f"tla-blood trace invalid: {tv_msg}")
        ev_ok, ev_msg = validate_trace(m, ev.get('trace'), ev_inv)
        if not ev_ok:
            result['mismatches'].append(f"everystate trace invalid: {ev_msg}")

    return result


# ---------------------------------------------------------------------------
# Shrinking (arith shape only)
# ---------------------------------------------------------------------------

def arith_candidates(m):
    if len(m['actions']) > 1:
        for i in range(len(m['actions'])):
            c = dict(m)
            c['actions'] = [a for j, a in enumerate(m['actions']) if j != i]
            yield c
    if len(m['init_states']) > 1:
        c = dict(m)
        c['init_states'] = [m['init_states'][0]]
        yield c
    if len(m['invariants']) > 1:
        c = dict(m)
        c['invariants'] = [m['invariants'][0]]
        yield c
    for i, a in enumerate(m['actions']):
        g = a['guard']
        if g[0] == 'bin' and g[1] in ('and', 'or'):
            c = dict(m)
            c['actions'] = [dict(x) for x in m['actions']]
            c['actions'][i]['guard'] = g[2]
            yield c
    # simplify one update to its var
    for i, a in enumerate(m['actions']):
        for v in m['vars']:
            if a['updates'][v] != ('var', v):
                c = dict(m)
                c['actions'] = [dict(x) for x in m['actions']]
                c['actions'][i]['updates'] = dict(a['updates'])
                c['actions'][i]['updates'][v] = ('var', v)
                yield c
    if m['K'] > 1:
        def clamp(e):
            if e[0] == 'int':
                return ('int', min(e[1], m['K'] - 1))
            if e[0] == 'if':
                return ('if', clamp(e[1]), clamp(e[2]), clamp(e[3]))
            if e[0] == 'bin':
                return ('bin', e[1], clamp(e[2]), clamp(e[3]))
            if e[0] == 'un':
                return ('un', e[1], clamp(e[2]))
            return e
        c = dict(m)
        c['K'] = m['K'] - 1
        c['init_states'] = [{v: min(val, c['K']) for v, val in st.items()} for st in m['init_states']]
        c['actions'] = [{'guard': clamp(a['guard']), 'updates': {v: clamp(e) for v, e in a['updates'].items()}}
                        for a in m['actions']]
        c['invariants'] = [(n, clamp(e)) for n, e in m['invariants']]
        yield c


def refresh_arith(m):
    m = dict(m)
    m['tla'] = arith_to_tla(m)
    m['cfg'] = arith_to_cfg(m)
    return m


def shrink_arith(m, workdir, tb, ev, base):
    best = refresh_arith(m)
    best_res = base
    changed = True
    while changed:
        changed = False
        for cand in list(arith_candidates(best)):
            cand = refresh_arith(cand)
            try:
                res = run_case(cand, workdir, tb, ev)
            except Exception:
                res = None
            if res is not None and res['mismatches']:
                best = cand
                best_res = res
                changed = True
                break
    return best, best_res


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument('--seeds', type=int, default=100)
    ap.add_argument('--start', type=int, default=1)
    ap.add_argument('--tla-blood', default='./tla-blood')
    ap.add_argument('--everystate', default='everystate')
    ap.add_argument('--workdir', default='~/.capy/work/fuzz')
    ap.add_argument('--findings', default='tools/fuzz-findings')
    ap.add_argument('--shrink', action='store_true')
    ap.add_argument('--stop-on-mismatch', action='store_true')
    ap.add_argument('--summary', default='')
    ap.add_argument('--no-arith', action='store_true')
    ap.add_argument('--only-shape', default='')
    args = ap.parse_args()

    workdir = Path(os.path.expanduser(args.workdir))
    workdir.mkdir(parents=True, exist_ok=True)
    run_dir = Path(tempfile.mkdtemp(prefix="run-", dir=str(workdir)))
    findings = Path(args.findings)
    findings.mkdir(parents=True, exist_ok=True)

    mismatches = []
    counts = {'ok': 0, 'invariant': 0, 'mismatch': 0}
    shapes = {}
    seen_shapes = {}
    seed = args.start
    run = 0
    while run < args.seeds:
        seed += 1
        m = gen_model(seed)
        if args.only_shape and m['shape'] != args.only_shape:
            continue
        run += 1
        r = run_case(m, run_dir, args.tla_blood, args.everystate)
        shapes[m['shape']] = shapes.get(m['shape'], 0) + 1
        if r['mismatches']:
            counts['mismatch'] += 1
            print(f"[seed {seed} {m['shape']}] MISMATCH: {'; '.join(r['mismatches'])}", flush=True)
            if args.shrink and m['shape'] == 'arith':
                try:
                    small, sres = shrink_arith(m, run_dir, args.tla_blood, args.everystate, r)
                    r = sres
                except Exception as exc:
                    print(f"  shrink failed: {exc}", flush=True)
            elif args.shrink:
                small = m
            else:
                small = m
            d = Path(tempfile.mkdtemp(prefix=f"seed-{seed}-", dir=str(findings)))
            (d / f"Fuzz{small['seed']}.tla").write_text(small['tla'])
            (d / f"Fuzz{small['seed']}.cfg").write_text(small['cfg'])
            (d / 'mismatch.json').write_text(json.dumps({
                'seed': seed, 'shape': small['shape'], 'mismatches': r['mismatches'],
                'tla_blood': r.get('tb'), 'everystate': r.get('ev'),
            }, indent=2))
            mismatches.append({'seed': seed, 'shape': m['shape'], 'mismatches': r['mismatches']})
            if args.stop_on_mismatch:
                break
        else:
            st = r['tb'].get('status') if r.get('tb') else 'unknown'
            if st.startswith('invariant'):
                st = 'invariant'
            counts[st] = counts.get(st, 0) + 1
        if run % 25 == 0:
            print(f"... {run} seeds, ok={counts.get('ok', 0)} invariant={counts.get('invariant', 0)} mismatches={counts['mismatch']}", flush=True)

    summary = {'seeds_run': run, 'start': args.start, 'shapes': shapes,
               'ok': counts.get('ok', 0), 'invariant': counts.get('invariant', 0),
               'mismatches': mismatches}
    if args.summary:
        sp = Path(args.summary)
        sp.parent.mkdir(parents=True, exist_ok=True)
        fd, tmp = tempfile.mkstemp(prefix=sp.name + ".", suffix=".tmp", dir=str(sp.parent))
        try:
            with os.fdopen(fd, "w") as f:
                f.write(json.dumps(summary, indent=2))
                f.flush()
                os.fsync(f.fileno())
            os.replace(tmp, sp)
        except BaseException:
            try:
                os.unlink(tmp)
            except OSError:
                pass
            raise
    print(json.dumps(summary))
    return 1 if mismatches else 0


if __name__ == '__main__':
    sys.exit(main())
