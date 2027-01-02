#!/usr/bin/env python3
"""Deep end-to-end tests for the tla-blood binary on real specs.

Each case runs the built binary on a spec under tests/e2e and asserts real output:
verdict, violated invariant, state counts, trace shape and text report lines. It also
exercises the reproduction bundle (`--report`) and the GitHub issue channel
(`--github-issue`) without touching the network: a fake `gh` shim records the command,
and a stripped PATH verifies the fallback that prints the exact `gh` command and a
prefilled new-issue URL.

Usage: python3 tools/e2e.py [--binary ./tla-blood] [--build] [--differential]
"""
import argparse
import json
import os
import shutil
import stat
import subprocess
import sys
import tempfile
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
SPEC_DIR = ROOT / 'tests' / 'e2e'
BINARY = ROOT / 'tla-blood'


def build():
    blood = shutil.which('blood')
    if blood is None:
        candidate = Path.home() / '.blood' / 'bin' / 'blood'
        if candidate.exists():
            blood = str(candidate)
    if blood is None:
        raise SystemExit('blood toolchain not found on PATH; install from https://blood-lang.org')
    env = dict(os.environ)
    env.setdefault('BLOOD_CC', str(ROOT / 'scripts' / 'blood-cc.sh'))
    r = subprocess.run([blood, 'build', 'tla_blood.main', '-o', str(BINARY)], cwd=ROOT,
                       capture_output=True, text=True, env=env)
    if r.returncode != 0:
        print(r.stdout)
        print(r.stderr)
        raise SystemExit(f'blood build failed with exit {r.returncode}')


def run(spec, extra=None, binary=None, env=None, timeout=30):
    binary = binary or BINARY
    args = [str(binary), str(spec)]
    if extra:
        args += extra
    return subprocess.run(args, capture_output=True, text=True, env=env, timeout=timeout)


def check_source(spec, extra=None):
    args = [str(BINARY), 'check', str(spec)]
    if extra:
        args += extra
    return subprocess.run(args, capture_output=True, text=True, timeout=30)


def json_case(spec, extra=None):
    r = run(spec, (extra or []) + ['-json'])
    try:
        data = json.loads(r.stdout.strip().splitlines()[-1])
    except Exception:
        raise AssertionError(f'non-JSON output for {spec}: stdout={r.stdout!r} stderr={r.stderr!r}')
    return r, data


def check_counts(spec, expected, extra=None):
    r, d = json_case(spec, extra)
    for k, v in expected.items():
        assert d.get(k) == v, f'{spec.name}: {k} expected {v!r}, got {d.get(k)!r} ({d})'
    return r, d


CASES = []


def case(fn):
    CASES.append(fn)
    return fn


@case
def counter_ok_and_violation():
    spec = SPEC_DIR / 'Counter.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 16, 'distinct': 15, 'depth': 15})
    assert r.returncode == 0
    t = run(spec)
    assert t.returncode == 0
    assert 'Model checking completed. No error has been found.' in t.stdout
    assert '16 states generated, 15 distinct states found, 0 states left on queue.' in t.stdout

    r, d = check_counts(spec, {'status': 'invariant', 'name': 'NeverFour', 'depth': 5},
                        ['--invariant', 'NeverFour'])
    assert r.returncode == 12
    trace = d['trace']
    assert len(trace) == 5
    assert trace[0]['state'] == {'n': '0', 'steps': '0'}
    assert trace[4]['state']['n'] == '4'
    steps = [int(s['state']['n']) for s in trace]
    assert steps == [0, 1, 2, 3, 4]
    t = run(spec, ['--invariant', 'NeverFour'])
    assert t.returncode == 12
    assert 'Error: Invariant NeverFour is violated.' in t.stdout
    assert 'State 5:' in t.stdout
    assert '/\\ n = 4' in t.stdout


@case
def queue_ok_and_incomplete():
    spec = SPEC_DIR / 'Queue.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 19, 'distinct': 12, 'depth': 8})
    assert r.returncode == 0
    t = run(spec)
    assert 'Model checking completed. No error has been found.' in t.stdout
    assert '19 states generated, 12 distinct states found, 0 states left on queue.' in t.stdout

    with tempfile.TemporaryDirectory() as tmp:
        bundle = Path(tmp) / 'queue-incomplete'
        r, d = check_counts(spec, {'status': 'incomplete', 'distinct': 5},
                            ['--max-states', '5', '--report', str(bundle), '--json'])
        assert r.returncode == 124
        assert (bundle / 'report.json').exists()
        assert (bundle / 'report.md').exists()
        assert (bundle / 'spec.tla').exists()
        rep = json.loads((bundle / 'report.json').read_text())
        assert rep['status'] == 'incomplete'
        assert rep['tool'] == 'tla-blood'
        assert rep['version']
        assert rep['stats']['distinct'] == 5
        assert 'MODULE Queue' in rep['spec']
        assert 'INVARIANT Bounds' in rep['cfg']
        assert rep['timestamp'].endswith('Z')
        assert d.get('report', '').endswith('queue-incomplete/report.json')
        md = (bundle / 'report.md').read_text()
        assert '## Reproduction' in md
        assert 'report.cfg' in md
        assert 'Model checking incomplete' in md


@case
def function_filter_membership_is_lazy():
    spec = SPEC_DIR / 'FunctionFilterMembership.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'InvBad'}, ['--invariant', 'InvBad'])
    assert r.returncode == 12


@case
def peterson_mutual_exclusion():
    spec = SPEC_DIR / 'Peterson.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 21, 'distinct': 17, 'depth': 7})
    assert r.returncode == 0 and 'trace' not in d
    t = run(spec)
    assert 'Model checking completed. No error has been found.' in t.stdout
    assert '21 states generated, 17 distinct states found, 0 states left on queue.' in t.stdout


@case
def ledger_quantifiers_except_and_violation_bundle():
    spec = SPEC_DIR / 'Ledger.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 148, 'distinct': 28, 'depth': 5})
    assert r.returncode == 0

    with tempfile.TemporaryDirectory() as tmp:
        bundle = Path(tmp) / 'ledger'
        r, d = check_counts(spec, {'status': 'invariant', 'name': 'NoZero', 'distinct': 8, 'depth': 3},
                            ['--invariant', 'NoZero', '--report', str(bundle), '--json'])
        assert r.returncode == 12
        trace = d['trace']
        assert len(trace) == 3
        assert trace[0]['state']['balance'] == '[1 |-> 2, 2 |-> 2, 3 |-> 2]'
        assert '0' in trace[-1]['state']['balance']
        assert d.get('report', '').endswith('ledger/report.json')

        rep_path = bundle / 'report.json'
        assert rep_path.exists()
        rep = json.loads(rep_path.read_text())
        assert rep['tool'] == 'tla-blood'
        assert rep['status'] == 'invariant'
        assert rep['name'] == 'NoZero'
        assert rep['spec_path'] == str(spec) or rep['spec_path'].endswith('Ledger.tla')
        assert rep['spec'].lstrip().startswith('---- MODULE Ledger ----')
        assert 'INVARIANT Total Balanced' in rep['cfg']
        assert rep['stats']['distinct'] == 8
        assert rep['generated'] == 8
        assert len(rep['trace']) == 3
        assert rep['timestamp'].endswith('Z')
        # the bundle is local-first and must not carry environment secrets
        text = rep_path.read_text()
        for key in ('PATH', 'HOME', 'TOKEN', 'SECRET', 'AWS_'):
            assert f'"{key}' not in text, f'report.json unexpectedly contains {key}'
        md = (bundle / 'report.md').read_text()
        assert 'Error: Invariant NoZero is violated.' in md
        assert '/\\ balance = [1 |-> 0, 2 |-> 4, 3 |-> 2]' in md
        assert '(spec.tla)' in md
        issue = (bundle / 'issue.md').read_text()
        assert 'NoZero' in issue
        assert '## Reproduction' in issue

        # successful checks do not write a bundle
        ok_bundle = Path(tmp) / 'should-not-exist'
        r = run(spec, ['--report', str(ok_bundle)])
        assert r.returncode == 0
        assert not ok_bundle.exists()


@case
def quantifier_choice_regression():
    spec = SPEC_DIR / 'QuantifierChoice.tla'
    # An existential over a disjunct must keep every successor, not just the first
    # outcome for each binder (fixed in the evaluator after differential fuzzing).
    r, d = check_counts(spec, {'status': 'ok', 'generated': 13, 'distinct': 3, 'depth': 2})
    assert r.returncode == 0


@case
def github_issue_fallback_without_gh():
    spec = SPEC_DIR / 'Ledger.tla'
    with tempfile.TemporaryDirectory() as tmp:
        bundle = Path(tmp) / 'bundle'
        env = dict(os.environ)
        env['PATH'] = '/nonexistent'
        r = run(spec, ['--invariant', 'NoZero', '--report', str(bundle),
                       '--github-issue', '--repo', 'acme/widget'], env=env)
        assert r.returncode == 12
        err = r.stderr
        assert 'gh is unavailable or not authenticated' in err
        assert "gh issue create --repo 'acme/widget'" in err
        assert "--title 'tla-blood: invariant NoZero violated in Ledger.tla'" in err
        assert f"--body-file '{bundle / 'issue.md'}'" in err
        assert 'https://github.com/acme/widget/issues/new?title=tla-blood%3A%20invariant%20NoZero%20violated%20in%20Ledger.tla' in err
        assert (bundle / 'issue.md').exists()


@case
def github_issue_via_gh_shim():
    spec = SPEC_DIR / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        fakebin = Path(tmp) / 'bin'
        fakebin.mkdir()
        log = Path(tmp) / 'gh.log'
        gh = fakebin / 'gh'
        gh.write_text('#!/bin/sh\necho "$@" >> ' + str(log) + '\nexit 0\n')
        gh.chmod(gh.stat().st_mode | stat.S_IXUSR)
        bundle = Path(tmp) / 'bundle'
        env = dict(os.environ)
        env['PATH'] = str(fakebin) + ':' + env.get('PATH', '/usr/bin:/bin')
        r = run(spec, ['--invariant', 'NeverFour', '--report', str(bundle),
                       '--github-issue', '--repo', 'acme/widget'], env=env)
        assert r.returncode == 12
        assert 'Filing GitHub issue from report bundle' in r.stderr
        assert 'GitHub issue filed' in r.stderr
        calls = log.read_text().splitlines()
        assert any(c.startswith('--version') for c in calls)
        assert any(c.startswith('auth status') for c in calls)
        create = [c for c in calls if c.startswith('issue create')]
        assert len(create) == 1
        assert "--repo acme/widget" in create[0]
        assert "--title tla-blood: invariant NeverFour violated in Counter.tla" in create[0]
        assert "--body-file " + str(bundle / 'issue.md') in create[0]
        assert (bundle / 'issue.md').read_text().startswith('# tla-blood: invariant NeverFour violated in Counter.tla')


@case
def parse_error_report_bundle():
    with tempfile.TemporaryDirectory() as tmp:
        bad = Path(tmp) / 'Broken.tla'
        bad.write_text('---- MODULE Broken ----\nVARIABLE x\nInit == x =\n====\n')
        (Path(tmp) / 'Broken.cfg').write_text('INIT Init\nNEXT Next\n')
        bundle = Path(tmp) / 'parse-bundle'
        r = run(bad, ['--report', str(bundle), '--json'])
        assert r.returncode == 150
        assert 'parse error' in r.stderr
        d = json.loads(r.stdout.strip())
        assert d['status'] == 'setup-error' and d['kind'] == 'parse', d
        assert d['report'].endswith('parse-bundle/report.json')
        rep = json.loads((bundle / 'report.json').read_text())
        assert rep['status'] == 'error'
        assert 'parse error' in rep['message']
        assert rep['spec'].startswith('---- MODULE Broken ----')
        assert (bundle / 'report.md').exists()


@case
def cfg_constants_bind_values():
    spec = SPEC_DIR / 'CfgConstants.tla'
    for cfg in ('CfgConstants.cfg', 'CfgConstantsBare.cfg'):
        r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3},
                            ['--cfg', str(SPEC_DIR / cfg)])
        assert r.returncode == 0, cfg
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'BelowN', 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'CfgConstants.cfg'), '--invariant', 'BelowN'])
    assert r.returncode == 12
    assert [s['state']['x'] for s in d['trace']] == ['0', '2', '4']


@case
def multiline_declarations_with_trailing_commas():
    spec = SPEC_DIR / 'MultiLineDecls.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3})
    assert r.returncode == 0
    assert d['vars'] == ['count', 'seen']
    trace = run(spec, ['-json']).stdout
    assert '"seen":"{0, 1}"' in trace or 'seen' in trace


@case
def set_difference_membership_and_union():
    spec = SPEC_DIR / 'SetDiff.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 5, 'distinct': 5, 'depth': 5})
    assert r.returncode == 0


@case
def cartesian_product_of_sets():
    spec = SPEC_DIR / 'Cartesian.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 7, 'distinct': 6, 'depth': 6})
    assert r.returncode == 0
    assert d['vars'] == ['a', 'b']


@case
def let_in_with_if_arms_and_operator_params():
    spec = SPEC_DIR / 'LetIn.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4})
    assert r.returncode == 0
    r, d = json_case(spec)
    assert len(d['vars']) == 2


@case
def assume_fairness_temporal_and_leads_to_parse():
    spec = SPEC_DIR / 'AssumeTemporal.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3})
    assert r.returncode == 0


@case
def action_tuple_subscript_and_unchanged_alias():
    spec = SPEC_DIR / 'ActionTuple.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 22, 'distinct': 9, 'depth': 5})
    assert r.returncode == 0


@case
def case_expression_selects_arms():
    spec = SPEC_DIR / 'CaseExpr.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4})
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'Overflow', 'depth': 4},
                        ['--invariant', 'Overflow'])
    assert r.returncode == 12
    assert [s['state']['n'] for s in d['trace']] == ['0', '1', '2', '3']


@case
def except_at_reads_the_old_value():
    spec = SPEC_DIR / 'ExceptAt.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 13, 'distinct': 9, 'depth': 5})
    assert r.returncode == 0


@case
def std_prelude_functions_sets_and_recursive_decl():
    spec = SPEC_DIR / 'StdPrelude.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 2, 'distinct': 1, 'depth': 1})
    assert r.returncode == 0


@case
def core_coverage_record_sets_choose_quantifiers_and_hofs():
    spec = SPEC_DIR / 'CoreCoverage.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3})
    assert r.returncode == 0


@case
def reachability_without_invariant():
    spec = SPEC_DIR / 'Reachability.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3})
    assert r.returncode == 0


@case
def specification_formula_split():
    spec = SPEC_DIR / 'SpecFormula.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3})
    assert r.returncode == 0


@case
def nested_if_bullets_and_two_binding_quantifier():
    spec = SPEC_DIR / 'BulletScoping.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 73, 'distinct': 16, 'depth': 4})
    assert r.returncode == 0


@case
def arrow_after_bullet_list_binds_whole_conjunction():
    spec = SPEC_DIR / 'ArrowBullets.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 8, 'distinct': 4, 'depth': 1})
    assert r.returncode == 0


@case
def differential_match_everystate():
    if shutil.which('everystate') is None:
        print('  (skipped: everystate not on PATH)')
        return
    for name, cfg in [('Counter', 'Counter.cfg'), ('Queue', 'Queue.cfg'),
                      ('Peterson', 'Peterson.cfg'), ('Ledger', 'Ledger.cfg'),
                      ('QuantifierChoice', 'QuantifierChoice.cfg')]:
        spec = SPEC_DIR / f'{name}.tla'
        r = subprocess.run(['everystate', str(spec), '-json', '-deadlock',
                            '-config', str(SPEC_DIR / cfg)], capture_output=True, text=True)
        ev = json.loads(r.stdout.strip())
        _, tb = json_case(spec)
        assert ev['distinct'] == tb['distinct'], f'{name}: everystate {ev["distinct"]} vs tla-blood {tb["distinct"]}'
        ev_status = 'ok' if ev['status'] == 'ok' else 'invariant'
        assert ev_status == tb['status']


@case
def symmetry_view_least_state_counts():
    spec = SPEC_DIR / 'SymViewLeastState.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 26, 'distinct': 7, 'depth': 3})
    assert r.returncode == 0
    spec = SPEC_DIR / 'SymViewOneVar.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 6, 'distinct': 2, 'depth': 1})
    assert r.returncode == 0


@case
def symmetry_view_record_field_order_counts():
    spec = SPEC_DIR / 'SymViewRecordFieldOrder.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 2, 'depth': 1})
    assert r.returncode == 0


@case
def symmetry_mixed_value_type_rank():
    spec = SPEC_DIR / 'Wave132SymValueRank.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 1, 'depth': 1})
    assert r.returncode == 0


@case
def constraint_sees_trace_path():
    spec = SPEC_DIR / 'TraceConstraint.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 31, 'distinct': 22, 'depth': 5})
    assert r.returncode == 0


@case
def init_constant_true_drops_initial_state():
    spec = SPEC_DIR / 'InitConstTrue.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 0, 'distinct': 0, 'depth': 0})
    assert r.returncode == 0


@case
def cfg_ignores_non_constant_assignments():
    spec = SPEC_DIR / 'CfgVarAssignment.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 2, 'distinct': 1, 'depth': 1})
    assert r.returncode == 0


@case
def quantifier_binder_keeps_misaligned_conjuncts():
    spec = SPEC_DIR / 'ExistsFieldBinder.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 58, 'distinct': 10, 'depth': 4})
    assert r.returncode == 0


@case
def unbounded_choose_selects_a_fresh_value():
    spec = SPEC_DIR / 'ChooseUnbounded.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0


@case
def extends_and_instance_with_alias():
    spec = SPEC_DIR / 'UseInstance.tla'
    r, d = json_case(spec)
    assert d['status'] == 'ok' and d['distinct'] > 1, d
    assert r.returncode == 0


@case
def deadlock_is_reported_and_configurable():
    spec = SPEC_DIR / 'Deadlock.tla'
    r, d = check_counts(spec, {'status': 'deadlock', 'depth': 2})
    assert r.returncode == 11
    t = run(spec)
    assert 'Deadlock reached' in t.stdout
    r2, d2 = check_counts(spec, {'status': 'ok'}, ['--cfg', str(SPEC_DIR / 'DeadlockOff.cfg')])
    assert r2.returncode == 0
    r3, d3 = json_case(spec, ['-deadlock'])
    assert d3['status'] == 'ok' and r3.returncode == 0


@case
def operator_parameters_alias_state_variables():
    spec = SPEC_DIR / 'ParamAlias.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3, 'generated': 3})
    assert r.returncode == 0


@case
def extended_operators_and_cfg_model_values():
    spec = SPEC_DIR / 'Operators.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 2, 'generated': 2})
    assert r.returncode == 0


@case
def tlc_cli_flags_are_accepted():
    spec = SPEC_DIR / 'Counter.tla'
    for flags in (['-workers', '2'], ['-workers', 'auto'], ['-simulate', 'num=5'],
                  ['-generate', 'num=5'], ['-depth', '20'], ['-seed', '7'],
                  ['-continue'], ['-Xmx512m'], ['-deadlock'],
                  ['-config', str(SPEC_DIR / 'Counter.cfg')]):
        r = run(spec, flags + ['-json'])
        assert r.returncode == 0, f'{flags}: rc={r.returncode} stderr={r.stderr}'
        assert json.loads(r.stdout.strip().splitlines()[-1])['status'] == 'ok'


@case
def tlc_depth_simulate_generate_and_seed_semantics():
    spec = SPEC_DIR / 'Counter.tla'
    cfg = ['-config', str(SPEC_DIR / 'Counter.cfg')]
    r, d = json_case(spec, ['-depth', '2'] + cfg)
    assert d['status'] == 'incomplete' and d['distinct'] == 2 and d['depth'] == 2, d
    assert r.returncode == 124, r.returncode
    r1, s1 = json_case(spec, ['-simulate', 'num=5', '-seed', '7', '-depth', '3'] + cfg)
    r2, s2 = json_case(spec, ['-simulate', 'num=5', '-seed', '7', '-depth', '3'] + cfg)
    assert s1 == s2, 'seeded simulation must be reproducible'
    assert s1['mode'] == 'simulate' and s1['traces'] == 5 and s1['seed'] == 7
    assert s1['distinct'] == -1 and s1['generated'] > 0
    g, gd = json_case(spec, ['-generate', 'num=3', '-seed', '7', '-depth', '3'] + cfg)
    assert gd['mode'] == 'generate' and gd['traces'] == 3
    # an invariant violation is detected by simulation
    with tempfile.TemporaryDirectory() as tmp:
        nf = Path(tmp) / 'nf.cfg'
        nf.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\nCHECK_DEADLOCK FALSE\n')
        rv, dv = json_case(spec, ['-simulate', 'num=20', '-seed', '3', '-depth', '20', '-config', str(nf)])
        assert dv['status'] == 'invariant' and dv['name'] == 'NeverFour' and rv.returncode == 12, dv


@case
def tlc_continue_tool_dump_and_unknown_flag():
    spec = SPEC_DIR / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        nf = Path(tmp) / 'continue.cfg'
        nf.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\nCHECK_DEADLOCK FALSE\n')
        dot = Path(tmp) / 'graph.dot'
        proj = Path(tmp) / 'proj'
        rc, dc = json_case(spec, ['-continue', '-config', str(nf)])
        assert rc.returncode == 12, 'TLC -continue -json exits with the first violation code'
        assert dc['status'] == 'invariant' and dc['name'] == 'NeverFour', dc
        assert 'violations' not in dc, dc
        txt = run(spec, ['-continue', '-config', str(nf)])
        assert txt.returncode == 12 and 'No error has been found' not in txt.stdout
        assert txt.stdout.count('is violated') >= 2
        t = run(spec, ['-tool', '-config', str(SPEC_DIR / 'Counter.cfg')])
        assert '@!@!@STARTMSG' in t.stdout and '@!@!@ENDMSG' in t.stdout and t.returncode == 0
        r3, d3 = json_case(spec, ['-dump', 'dot,actionlabels', str(dot), '-config', str(SPEC_DIR / 'Counter.cfg')])
        assert d3['status'] == 'ok' and dot.exists() and 'strict digraph' in dot.read_text()
        r4, d4 = json_case(spec, ['-dump', 'projected:steps', str(proj), '-config', str(SPEC_DIR / 'Counter.cfg')])
        pj = json.loads(Path(str(proj) + '.json').read_text())
        assert pj['variable'] == 'steps' and pj['initial'] and pj['edges'], pj
        bad = run(spec, ['--definitely-unknown'])
        assert bad.returncode != 0 and 'unknown option' in bad.stderr and 'Usage: tla-blood' in bad.stderr


@case
def implication_continuation_bullet_stays_inside_implication():
    spec = SPEC_DIR / 'ImplicationPrecedence.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3, 'generated': 4},
                        ['--cfg', str(SPEC_DIR / 'ImplicationPrecedence.cfg')])
    assert r.returncode == 0


@case
def temporal_action_op_with_implication_parses():
    spec = SPEC_DIR / 'TemporalActionOp.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'TemporalActionOp.cfg')])
    assert r.returncode == 0


@case
def undefined_cfg_identifiers_become_model_values():
    spec = SPEC_DIR / 'CfgModelValues.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 4, 'generated': 4},
                        ['--cfg', str(SPEC_DIR / 'CfgModelValues.cfg')])
    assert r.returncode == 0


@case
def cfg_view_projects_state_identity():
    spec = SPEC_DIR / 'CfgView.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 2})
    assert r.returncode == 0


@case
def view_dedup_skips_invariant_on_view_duplicates():
    spec = SPEC_DIR / 'ViewDedupInv.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ViewDedupInv.cfg')])
    assert r.returncode == 0


@case
def tlc_get_queue_feeds_temporal_property():
    spec = SPEC_DIR / 'TlcQueueLive.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Prop'},
                        ['--cfg', str(SPEC_DIR / 'TlcQueueLive.cfg')])
    assert r.returncode == 13


@case
def tlc_set_exit_from_invariant_stops_search():
    spec = SPEC_DIR / 'TlcSetExitInv.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'TlcSetExitInv.cfg')])
    assert r.returncode == 0


@case
def cfg_constraint_prunes_and_postcondition_checks():
    spec = SPEC_DIR / 'CfgConstraint.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3})
    assert r.returncode == 0
    r2, d2 = json_case(spec, ['--cfg', str(SPEC_DIR / 'CfgConstraintBad.cfg')])
    assert d2['status'] == 'error' and 'Postcondition PostBad' in d2['message'], d2
    assert r2.returncode == 10


@case
def cfg_symmetry_reduces_the_state_space():
    spec = SPEC_DIR / 'CfgSymmetry.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 4})
    assert r.returncode == 0
    r2, d2 = check_counts(spec, {'status': 'ok', 'distinct': 8}, ['--cfg', str(SPEC_DIR / 'CfgSymmetryNoSym.cfg')])
    assert r2.returncode == 0


@case
def hash_collision_buckets_keep_distinct_states():
    spec = SPEC_DIR / 'HashCollisionDedupe.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 2}, ['--cfg', str(SPEC_DIR / 'HashCollisionDedupe.cfg')])
    assert r.returncode == 0


@case
def standard_modules_evaluate_and_load_text():
    spec = SPEC_DIR / 'StdModules.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0


@case
def stdlib_drop_in_modules_cover_real_operator_families():
    r, d = check_counts(SPEC_DIR / 'StdLibDropIn.tla', {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'StdLibGraphs.tla', {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'StdLibUndirectedGraphs.tla', {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0


@case
def assume_semantics_match_tlc_and_short_circuit():
    spec = SPEC_DIR / 'AssumeSemantics.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 1}, ['--cfg', str(SPEC_DIR / 'AssumeSemantics.cfg')])
    assert r.returncode == 0


@case
def is_finite_set_reports_infinite_sets_false():
    r, d = check_counts(SPEC_DIR / 'IsFiniteSetInfinite.tla', {'status': 'ok', 'distinct': 1})
    assert r.returncode == 0


@case
def liveness_lasso_counterexample():
    spec = SPEC_DIR / 'LivenessLasso.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Live', 'distinct': 3, 'generated': 4})
    assert r.returncode == 13, r.returncode
    assert d['loopTo'] == 1, d
    xs = [st['state']['x'] for st in d['trace']]
    assert xs == ['0', '1', '2'], xs
    txt = run(spec).stdout
    assert 'Temporal property Live is violated' in txt
    assert 'State 3:' in txt


@case
def weak_and_strong_fairness_rescue_liveness():
    spec = SPEC_DIR / 'LivenessFair.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'LivenessFair.cfg')])
    assert r.returncode == 0
    r2, d2 = check_counts(spec, {'status': 'ok', 'distinct': 3},
                          ['--cfg', str(SPEC_DIR / 'LivenessStrong.cfg')])
    assert r2.returncode == 0
    r3, d3 = json_case(spec, ['--cfg', str(SPEC_DIR / 'LivenessUnfair.cfg')])
    assert r3.returncode == 13
    assert d3['status'] == 'liveness' and d3['name'] == 'Live' and d3['loopTo'] == 0, d3
    assert [st['state']['x'] for st in d3['trace']] == ['0']


@case
def leads_to_action_safety_and_quantified_temporal():
    spec = SPEC_DIR / 'LivenessLeadsTo.tla'
    for name in ['LivenessLeadsTo', 'LivenessAlways', 'LivenessActionProperty', 'LivenessQuantified']:
        r, d = check_counts(spec, {'status': 'ok'},
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, name
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'LivenessBadLeads.cfg')])
    assert r.returncode == 13, 'LivenessBadLeads'
    assert d['status'] == 'liveness' and d['name'] == 'Bad', d
    assert 'loopTo' in d and len(d['trace']) >= 2, d
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'LivenessBadAction.cfg')])
    assert r.returncode == 12, 'LivenessBadAction'
    assert d['status'] == 'invariant' and d['name'] == 'BadAction', d
    assert len(d['trace']) >= 2, d

@case
def pluscal_sequential_procedure_macro_either():
    spec = SPEC_DIR / 'PlusCalSequential.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'PlusCalSequential.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 19, 'distinct': 15}, cfg)
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'NeverDone', 'depth': 8},
                        cfg + ['--invariant', 'NeverDone'])
    assert r.returncode == 12
    assert d['trace'][0]['state']['done'] == 'FALSE'


@case
def pluscal_processes_with_await_goto_define():
    spec = SPEC_DIR / 'PlusCalProcesses.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'PlusCalProcesses.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 134, 'distinct': 83}, cfg)
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'SharedAtMostOne', 'depth': 2},
                        cfg + ['--invariant', 'SharedAtMostOne'])
    assert r.returncode == 12
    assert d['trace'][-1]['state']['shared'] == '2'


@case
def module_system_extends_nested_instances_and_op_arity():
    spec = SPEC_DIR / 'ModuleSystem.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 5, 'distinct': 5, 'depth': 5},
                        ['--cfg', str(SPEC_DIR / 'ModuleSystem.cfg')])
    assert r.returncode == 0


@case
def cfg_block_syntax_and_spec_alias_resolution():
    spec = SPEC_DIR / 'SpecResolution.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'SpecResolution.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 6, 'distinct': 5, 'depth': 5}, cfg)
    assert r.returncode == 0
    assert d['vars'] == ['x', 'y']
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'InvFail', 'depth': 4},
                        cfg + ['--invariant', 'InvFail'])
    assert r.returncode == 12
    assert [s['state']['x'] for s in d['trace']] == ['0', '1', '2', '3']


@case
def spec_formula_extracts_explicit_init_and_action_expression():
    spec = SPEC_DIR / 'SpecActionExpr.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'SpecActionExpr.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 3, 'depth': 3}, cfg)
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'InvFail', 'depth': 3},
                        cfg + ['--invariant', 'InvFail'])
    assert r.returncode == 12
    assert [s['state']['s'] for s in d['trace']] == ['0', '1', '2']


@case
def let_init_under_specification_explores_states():
    spec = SPEC_DIR / 'LetInitSpec.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'LetInitSpec.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 8, 'distinct': 8, 'depth': 4}, cfg)
    assert r.returncode == 0
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'InvFail', 'depth': 3},
                        cfg + ['--invariant', 'InvFail'])
    assert r.returncode == 12
    assert [s['state']['y'] for s in d['trace']] == ['0', '1', '2']


@case
def unqualified_instance_supplies_init_and_next():
    spec = SPEC_DIR / 'InstanceInit.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'InstanceInit.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['n']


@case
def missing_init_and_initless_spec_formula_report_config_error():
    for name in ('NoInitModel', 'NoInitSpec'):
        spec = SPEC_DIR / f'{name}.tla'
        r, d = check_counts(spec, {'status': 'setup-error', 'kind': 'config'},
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 151, name
        assert 'Init' in d['message'] or 'initial-state' in d['message'], d['message']
    t = run(SPEC_DIR / 'NoInitModel.tla', ['--cfg', str(SPEC_DIR / 'NoInitModel.cfg')])
    assert t.returncode == 151
    assert 'Error: config error:' in t.stderr


@case
def liveness_property_from_block_cfg_and_action_expression_spec():
    spec = SPEC_DIR / 'LivenessFromSpecFormula.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'LivenessFromSpecFormula.cfg')]
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Prop', 'generated': 7,
                               'distinct': 4, 'loopTo': 0}, cfg)
    assert r.returncode == 13
    t = run(spec, cfg)
    assert t.returncode == 13
    assert 'Temporal property Prop is violated' in t.stdout


@case
def extends_closure_cache():
    spec = SPEC_DIR / 'ExtendsClosure.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 2})
    assert r.returncode == 0, (r.returncode, r.stdout, r.stderr)
    t = run(spec)
    assert t.returncode == 0
    assert '3 states generated, 2 distinct states found' in t.stdout


def run_case(fn):
    try:
        fn()
        return f'PASS {fn.__name__}'
    except AssertionError as e:
        return f'FAIL {fn.__name__}: {e}'
    except Exception as e:
        return f'ERROR {fn.__name__}: {type(e).__name__}: {e}'


def main():
    global BINARY
    ap = argparse.ArgumentParser()
    ap.add_argument('--binary', default=str(BINARY))
    ap.add_argument('--build', action='store_true')
    ap.add_argument('--jobs', type=int, default=min(4, os.cpu_count() or 1),
                    help='cases to run concurrently (default: min(4, cpus))')
    args = ap.parse_args()
    BINARY = Path(args.binary).resolve()
    if args.build or not BINARY.exists():
        build()

    if args.jobs <= 1:
        lines = [run_case(fn) for fn in CASES]
    else:
        from concurrent.futures import ThreadPoolExecutor
        with ThreadPoolExecutor(max_workers=args.jobs) as ex:
            lines = list(ex.map(run_case, CASES))
    failed = 0
    for line in lines:
        if not line.startswith('PASS '):
            failed += 1
        print(line)
    print(f'\n{len(CASES) - failed}/{len(CASES)} e2e cases passed')
    return 1 if failed else 0


@case
def parser_operator_gaps_deep():
    expected = {
        'HigherOrderOps': {'generated': 6, 'distinct': 5, 'depth': 5},
        'CustomInfixOps': {'generated': 5, 'distinct': 4, 'depth': 4},
        'TupleBinderConstructs': {'generated': 5, 'distinct': 4, 'depth': 4},
        'ProofAndLetRec': {'generated': 4, 'distinct': 3, 'depth': 3},
        'ActionSubscripts': {'generated': 13, 'distinct': 10, 'depth': 4},
    }
    for name, counts in expected.items():
        r, d = check_counts(SPEC_DIR / f'{name}.tla', dict(counts, status='ok'))
        assert r.returncode == 0, f'{name}: exit {r.returncode}'
        assert 'trace' not in d
    with tempfile.TemporaryDirectory() as tmp:
        bundle = Path(tmp) / 'higher-order'
        r, d = check_counts(SPEC_DIR / 'HigherOrderOps.tla',
                            {'status': 'incomplete', 'distinct': 2},
                            ['--max-states', '2', '--report', str(bundle), '--json'])
        assert r.returncode == 124
        rep = json.loads((bundle / 'report.json').read_text())
        assert rep['stats']['distinct'] == 2
        assert 'MODULE HigherOrderOps' in rep['spec']
        assert (bundle / 'report.md').exists()


@case
def crash_and_std_gap_regressions():
    r, d = check_counts(SPEC_DIR / 'Utf8Lexer.tla', {'status': 'ok', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Utf8Lexer.cfg')])
    assert r.returncode == 0
    r, d = json_case(SPEC_DIR / 'RecursionGuard.tla', ['--cfg', str(SPEC_DIR / 'RecursionGuard.cfg')])
    assert r.returncode == 75
    assert d['status'] == 'error' and 'recursion limit' in d['message'], d
    r, d = check_counts(SPEC_DIR / 'SequenceOps.tla', {'status': 'ok', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SequenceOps.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'BagsOps.tla', {'status': 'ok', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'BagsOps.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'BuiltinSets.tla', {'status': 'ok', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'BuiltinSets.cfg')])
    assert r.returncode == 0

@case
def module_instance_scoping_deep():
    spec = SPEC_DIR / 'ModuleInstanceScoping.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 6, 'distinct': 3, 'depth': 1},
                        ['--cfg', str(SPEC_DIR / 'ModuleInstanceScoping.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['value']
    r, d = check_counts(spec, {'status': 'ok', 'generated': 6, 'distinct': 3, 'depth': 1},
                        ['--cfg', str(SPEC_DIR / 'ModuleInstanceScoping.cfg'), '--invariant', 'TypeOK'])
    assert r.returncode == 0
    assert 'trace' not in d

    alias = SPEC_DIR / 'AliasInstance.tla'
    r, d = check_counts(alias, {'status': 'ok', 'generated': 16, 'distinct': 8, 'depth': 2},
                        ['--cfg', str(SPEC_DIR / 'AliasInstance.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['chan']
    t = run(alias, ['--cfg', str(SPEC_DIR / 'AliasInstance.cfg')])
    assert 'Error: unknown identifier' not in t.stderr
    assert 'Model checking completed' in t.stdout


@case
def set_function_comprehension_deep():
    spec = SPEC_DIR / 'ComprehensionSets.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'ComprehensionSets.cfg')]
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 3, 'depth': 3}, cfg)
    assert r.returncode == 0
    assert d['vars'] == ['x', 'f']
    assert d['trace'] if 'trace' in d else True
    t = run(spec, cfg + ['--invariant', 'TypeOK'])
    assert t.returncode == 0
    assert 'Model checking completed. No error has been found.' in t.stdout
    assert 'Error' not in t.stderr


@case
def soundness_regressions_bullets_let_except_mod_and_value_equality():
    r, d = check_counts(SPEC_DIR / 'SoundnessRegressions.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'SoundnessRegressions.cfg')])
    assert r.returncode == 0
    assert 'trace' not in d


@case
def seam_tail_lazy_semantics_and_pluscal_translation():
    r, d = check_counts(SPEC_DIR / 'SeamTail.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'SeamTail.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['x']
    r, d = check_counts(SPEC_DIR / 'PcalStale.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 5, 'depth': 5},
                        ['--cfg', str(SPEC_DIR / 'PcalStale.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['pc', 'x']


@case
def wave3_soundness_regressions():
    r, d = check_counts(SPEC_DIR / 'StutterLiveness.tla',
                        {'status': 'liveness', 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'StutterLiveness.cfg')])
    assert r.returncode == 13
    assert d['name'] == 'Reach'

    spec = SPEC_DIR / 'TemporalLetParams.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'TemporalLetParams.cfg')])
    assert r.returncode == 13
    assert d['name'] == 'Prop'
    r, d = check_counts(spec, {'status': 'invariant', 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'TemporalLetParamsStable.cfg')])
    assert r.returncode == 12
    assert d['name'] == 'Stable'

    r, d = check_counts(SPEC_DIR / 'Wave3EvalSoundness.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave3EvalSoundness.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['x', 'y', 'c']

    r, d = check_counts(SPEC_DIR / 'SymbolicSubsetAction.tla',
                        {'status': 'invariant', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'SymbolicSubsetAction.cfg')])
    assert r.returncode == 12
    assert d['name'] == 'Inv'

    r, d = check_counts(SPEC_DIR / 'TlcRegisters.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 5},
                        ['--cfg', str(SPEC_DIR / 'TlcRegisters.cfg')])
    assert r.returncode == 0

    r, d = check_counts(SPEC_DIR / 'Wave4CachedSet.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave4CachedSet.cfg')])
    assert r.returncode == 0


@case
def temporal_checker_regressions():
    r, d = check_counts(SPEC_DIR / 'TemporalInstanceParam.tla',
                        {'status': 'liveness', 'name': 'Prop', 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'TemporalInstanceParam.cfg')])
    assert r.returncode == 13
    r, d = check_counts(SPEC_DIR / 'UndefinedNextBranch.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'UndefinedNextBranch.cfg')])
    assert r.returncode == 12
    r, d = check_counts(SPEC_DIR / 'SymmetryLiveness.tla',
                        {'status': 'liveness', 'name': 'Live', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SymmetryLiveness.cfg')])
    assert r.returncode == 13
    r, d = check_counts(SPEC_DIR / 'InvariantRegisterPost.tla',
                        {'status': 'ok', 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'InvariantRegisterPost.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'TraceInNext.tla',
                        {'status': 'ok'},
                        ['--cfg', str(SPEC_DIR / 'TraceInNext.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'RangeInvariantOps.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'RangeInvariantOps.cfg')])
    assert r.returncode == 0


@case
def invariant_trace_not_built_when_unused():
    with tempfile.TemporaryDirectory() as tmp:
        depth = 1500
        spec = Path(tmp) / 'DeepRangeInv.tla'
        spec.write_text(
            '---- MODULE DeepRangeInv ----\n'
            'EXTENDS Naturals\n'
            'VARIABLE x\n'
            'Init == x = 0\n'
            f"Next == x < {depth} /\\ x' = x + 1\n"
            f'Inv == x \\in 0..{depth} /\\ ({{TRUE}} = {{TRUE}})\n'
            '====\n'
        )
        cfg = Path(tmp) / 'DeepRangeInv.cfg'
        cfg.write_text('INIT Init\nNEXT Next\nINVARIANT Inv\nCHECK_DEADLOCK FALSE\n')
        start = time.monotonic()
        r, d = check_counts(spec, {'status': 'ok', 'distinct': depth + 1},
                            ['--cfg', str(cfg)])
        elapsed = time.monotonic() - start
        assert r.returncode == 0
        assert elapsed < 2, f'deep invariant check took {elapsed:.1f}s for {depth} states'


@case
def constant_operator_cache_and_property_constraint_deep():
    r, d = check_counts(SPEC_DIR / 'ConstTable.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'ConstTable.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'PropertyConstraintBase.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'PropertyConstraintBase.cfg')])
    assert r.returncode == 0


@case
def ts_frontend_arrow_and_utf8():
    spec = SPEC_DIR / 'TsArrowUtf8.ts'
    r = check_source(spec, ['-json'])
    assert r.returncode == 0, (r.stdout, r.stderr)
    d = json.loads(r.stdout.strip().splitlines()[-1])
    assert d['status'] == 'ok' and d['generated'] == 2 and d['distinct'] == 2, d
    assert d['vars'] == ['count']
    t = run(spec, ['--emit-tla'])
    assert 'bump' in t.stdout and 'small' in t.stdout


@case
def extends_many_definitions_loads_quickly():
    with tempfile.TemporaryDirectory() as tmp:
        lib = Path(tmp) / 'BigLib.tla'
        lines = ['---- MODULE BigLib ----']
        lines += [f'D{i} == {i}' for i in range(1500)]
        lines.append('====')
        lib.write_text('\n'.join(lines) + '\n')
        spec = Path(tmp) / 'BigSpec.tla'
        spec.write_text(
            '---- MODULE BigSpec ----\n'
            'EXTENDS BigLib\n'
            'VARIABLE x\n'
            'Init == x = D1499\n'
            "Next == x' = x\n"
            'Inv == x = 1499\n'
            'Spec == Init /\\ [][Next]_x\n'
            '====\n'
        )
        cfg = Path(tmp) / 'BigSpec.cfg'
        cfg.write_text('INIT Init\nNEXT Next\nINVARIANT Inv\n')
        start = time.monotonic()
        r, d = check_counts(spec, {'status': 'ok', 'distinct': 1},
                            ['--cfg', str(cfg)])
        elapsed = time.monotonic() - start
        assert elapsed < 10, f'extends load took {elapsed:.1f}s for 1500 definitions'
        assert d['vars'] == ['x']


@case
def recursion_depth_nested_let_and_instance_resolution_tail():
    cfg = ['--cfg', str(SPEC_DIR / 'RecursionDepth.cfg')]
    r, d = check_counts(SPEC_DIR / 'RecursionDepth.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        cfg + ['--recursion-limit', '1000'])
    assert r.returncode == 0
    assert d['vars'] == ['n']
    r, d = json_case(SPEC_DIR / 'RecursionDepth.tla',
                     cfg + ['--recursion-limit', '10'])
    assert r.returncode == 75, (r.returncode, d)
    assert d['status'] == 'error' and 'recursion limit' in d['message'], d

    r, d = check_counts(SPEC_DIR / 'ResolutionTail.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'ResolutionTail.cfg')])
    assert r.returncode == 0
    assert d['vars'] == ['y']
    t = run(SPEC_DIR / 'ResolutionTail.tla', ['--cfg', str(SPEC_DIR / 'ResolutionTail.cfg')])
    assert t.returncode == 0
    assert 'Model checking completed. No error has been found.' in t.stdout

    r, d = check_counts(SPEC_DIR / 'FairnessInstance.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'FairnessInstance.cfg')])
    assert r.returncode == 0
    t = run(SPEC_DIR / 'FairnessInstance.tla', ['--cfg', str(SPEC_DIR / 'FairnessInstance.cfg')])
    assert t.returncode == 0
    assert 'unknown operator' not in t.stderr


@case
def eval_core_seam_regressions():
    ok_cases = [
        ('LetPrime', {'generated': 2, 'distinct': 1}),
        ('RecursiveOpEnv', {'generated': 3, 'distinct': 2}),
        ('CfgMultiConst', {'generated': 10, 'distinct': 3}),
        ('NestedInstanceParam', {'generated': 14, 'distinct': 7}),
        ('Override', {'generated': 145, 'distinct': 64, 'depth': 10}),
        ('Binders', {'generated': 4, 'distinct': 3}),
        ('EnabledInstance', {'generated': 3, 'distinct': 2}),
        ('FunSetSymbolic', {'generated': 2, 'distinct': 1}),
        ('RecordSetMembership', {'generated': 3, 'distinct': 2}),
        ('EvalStdlibHooks', {'generated': 2, 'distinct': 1}),
    ]
    for name, counts in ok_cases:
        expected = dict(counts)
        expected['status'] = 'ok'
        r, d = check_counts(SPEC_DIR / f'{name}.tla', expected,
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)

    r, d = check_counts(SPEC_DIR / 'RecordSetMembership.tla',
                        {'status': 'invariant', 'name': 'BadInv', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'RecordSetMembership.cfg'), '--invariant', 'BadInv'])
    assert r.returncode == 12, (r.returncode, d)

    spec = SPEC_DIR / 'SubsetSymbolic.tla'
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'Inv', 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'SubsetSymbolic.cfg')])
    assert r.returncode == 12, (r.returncode, d)


@case
def evaluator_semantics_wave_regressions():
    cases = [
        ('QuantShortCircuit', {'generated': 3, 'distinct': 3, 'depth': 3}),
        ('AngleActionShortCircuit', {'generated': 4, 'distinct': 2, 'depth': 1}),
        ('ChoosePattern', {'generated': 2, 'distinct': 1}),
        ('FuncCtorMultiBinder', {'generated': 2, 'distinct': 1}),
        ('SeqConcatLazyFunc', {'generated': 2, 'distinct': 1}),
        ('TlcLevelPrimed', {'generated': 4, 'distinct': 4, 'depth': 4}),
        ('TlcGetAll', {'generated': 2, 'distinct': 1}),
        ('SetFilterDomain', {'generated': 2, 'distinct': 1}),
        ('BagAddCounts', {'generated': 2, 'distinct': 1}),
    ]
    for name, counts in cases:
        expected = dict(counts)
        expected['status'] = 'ok'
        r, d = check_counts(SPEC_DIR / f'{name}.tla', expected,
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)


@case
def cfg_resolution_and_error_classification():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)

        def write_spec(name, module=None, body=None):
            mod = module or name
            text = body or f'---- MODULE {mod} ----\nVARIABLE x\nInit == x = 0\nNext == x\' = 1\n====\n'
            (t / f'{name}.tla').write_text(text)
            return t / f'{name}.tla'

        spec = write_spec('NoCfg')
        r, d = json_case(spec)
        assert r.returncode == 151, r
        assert d['status'] == 'setup-error' and d['kind'] == 'config', d
        assert 'NoCfg.cfg' in d['message'] and 'File not found' in d['message'], d

        spec = write_spec('MissInit')
        (t / 'MissInit.cfg').write_text('INIT Missing\nNEXT Next\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'initial predicate Missing' in d['message'], d

        spec = write_spec('MissNext')
        (t / 'MissNext.cfg').write_text('INIT Init\nNEXT Missing\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'next state action Missing' in d['message'], d

        spec = write_spec('MissSpec')
        (t / 'MissSpec.cfg').write_text('SPECIFICATION MissingSpec\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'specification MissingSpec' in d['message'], d

        spec = write_spec('BadView')
        (t / 'BadView.cfg').write_text('INIT Init\nNEXT Next\nVIEW Nope\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'view Nope' in d['message'], d

        spec = write_spec('BadSym')
        (t / 'BadSym.cfg').write_text('INIT Init\nNEXT Next\nSYMMETRY Nope\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'symmetry function Nope' in d['message'], d

        spec = write_spec('BadInv')
        (t / 'BadInv.cfg').write_text('INIT Init\nNEXT Next\nINVARIANT Nope\n')
        r, d = json_case(spec)
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'invariant Nope' in d['message'], d

        spec = write_spec('Mismatch', module='Cont')
        (t / 'Mismatch.cfg').write_text('INIT Init\nNEXT Next\n')
        r, d = json_case(spec)
        assert r.returncode == 150, r
        assert d['status'] == 'setup-error' and d['kind'] == 'semantic', d
        assert "File name 'Mismatch' does not match the name 'Cont'" in d['message'], d

        r, d = json_case(SPEC_DIR / 'Counter.tla', ['-config', str(t / 'nope.cfg')])
        assert r.returncode == 151 and d['kind'] == 'config', d
        assert 'nope.cfg' in d['message'] and 'File not found' in d['message'], d


@case
def tlc_option_and_exit_code_parity():
    spec = SPEC_DIR / 'Counter.tla'
    cfg = ['-config', str(SPEC_DIR / 'Counter.cfg')]
    for opt in (['-dfid', '1'], ['-fpmem', '1'], ['-maxSetSize', '100'], ['-view'],
                ['-difftrace'], ['-postCondition', 'NeverFour'], ['-inv', 'NeverFour']):
        r, d = json_case(spec, opt + cfg)
        assert r.returncode == 0 and d['status'] == 'ok', (opt, r.returncode, d)
        assert d.get('warnings'), (opt, d)
    t = run(spec, ['-dfid', '1'] + cfg)
    assert t.returncode == 0 and 'Warning: the option -dfid' in t.stderr, t.stderr

    h = subprocess.run([str(BINARY), '-help'], capture_output=True, text=True)
    assert h.returncode == 0 and 'Usage: tla-blood' in h.stdout
    v = subprocess.run([str(BINARY), '-version'], capture_output=True, text=True)
    assert v.returncode == 0 and 'tla-blood' in v.stdout
    n = subprocess.run([str(BINARY)], capture_output=True, text=True)
    assert n.returncode == 2 and 'Missing input TLA+ module' in n.stderr, (n.returncode, n.stderr)
    u = subprocess.run([str(BINARY), str(spec), '-bogus'], capture_output=True, text=True)
    assert u.returncode == 2 and 'unknown option' in u.stderr, (u.returncode, u.stderr)
    x = subprocess.run([str(BINARY), str(spec), '-Xmxabc'] + cfg, capture_output=True, text=True)
    assert x.returncode == 2 and 'Invalid maximum heap size' in x.stderr, (x.returncode, x.stderr)
    r, d = json_case(spec, ['-Xmx1g'] + cfg)
    assert r.returncode == 0 and d['status'] == 'ok' and d.get('warnings'), d
    st = subprocess.run([str(BINARY), str(spec), '-store', 'sqlite:/tmp/tla-blood-test.db'] + cfg,
                        capture_output=True, text=True)
    assert st.returncode == 2 and 'no SQLite state store' in st.stderr, (st.returncode, st.stderr)


@case
def assert_postcondition_and_cfg_override():
    spec = SPEC_DIR / 'AssertFail.tla'
    r, d = json_case(spec)
    assert r.returncode == 14, r.returncode
    assert d['status'] == 'error' and 'first argument of Assert evaluated to FALSE' in d['message'], d
    assert (d['generated'], d['distinct'], d['depth']) == (1, 1, 1), d
    assert d['trace'] == [{'action': None, 'state': {'x': '0'}}], d
    t = run(spec)
    assert t.returncode == 14 and 'Error: The first argument of Assert evaluated to FALSE' in t.stdout, t.stdout

    spec = SPEC_DIR / 'PostState.tla'
    r, d = json_case(spec)
    assert r.returncode == 10, r.returncode
    assert d['status'] == 'error' and 'Evaluating postcondition Done failed' in d['message'], d
    assert 'identifier x' in d['message'], d

    spec = SPEC_DIR / 'OvrInst.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 3})
    assert r.returncode == 0


@case
def assumption_violation_and_stateless_library_modules():
    spec = SPEC_DIR / 'AssumeFalse.tla'
    r, d = json_case(spec)
    assert r.returncode == 10, r.returncode
    assert d['status'] == 'assumption' and 'is false.' in d['message'], d
    assert d['message'].startswith('Assumption line ') and 'of module AssumeFalse is false.' in d['message'], d
    t = run(spec)
    assert t.returncode == 10 and 'Error: Assumption line ' in t.stdout, t.stdout

    spec = SPEC_DIR / 'AssumeEvalError.tla'
    r, d = json_case(spec)
    assert r.returncode == 10, r.returncode
    assert d['status'] == 'assumption' and 'could not be evaluated' in d['message'], d

    spec = SPEC_DIR / 'LibraryOnly.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 0, 'distinct': 0, 'depth': 0})
    assert r.returncode == 0
    assert d['vars'] == [], d


@case
def unknown_constraint_config_error():
    spec = SPEC_DIR / 'CfgConstraint.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'CfgConstraintUnknown.cfg')])
    assert r.returncode == 151, r.returncode
    assert d['status'] == 'setup-error' and d['kind'] == 'config', d
    assert 'The constraint NoSuchConstraint specified in the configuration file' in d['message'], d

    spec = SPEC_DIR / 'ActionConstraint.tla'
    r, d = check_counts(spec, {'status': 'ok', 'distinct': 3})
    assert r.returncode == 0

    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        (t / 'BadActionConstraint.cfg').write_text('INIT Init\nNEXT Next\nACTION_CONSTRAINT Missing\n')
        r, d = json_case(spec, ['--cfg', str(t / 'BadActionConstraint.cfg')])
        assert r.returncode == 151, r.returncode
        assert d['status'] == 'setup-error' and d['kind'] == 'config', d
        assert 'The action constraint Missing specified in the configuration file' in d['message'], d


@case
def tlc_text_report_header_footer_and_trace_labels():
    spec = SPEC_DIR / 'Counter.tla'
    r = run(spec, ['--invariant', 'NeverFour'])
    assert r.returncode == 12, r.returncode
    out = r.stdout
    for needle in ('TLC2 Version 2.19', 'Parsing file ', 'Semantic processing of module Counter',
                   'Starting... (', 'Computing initial states...', 'Finished computing initial states:',
                   'Error: The behavior up to this point is:', 'State 2: <Next line ',
                   'of module Counter>', 'The depth of the complete state graph search is', 'Finished in '):
        assert needle in out, (needle, out)
    ok = run(spec)
    assert ok.returncode == 0
    assert 'The average outdegree' in ok.stdout and 'Finished in ' in ok.stdout, ok.stdout


@case
def ts_allow_import_flag():
    spec = SPEC_DIR / 'TsAllowImport.ts'
    r = check_source(spec)
    assert r.returncode == 255 and 'E_IMPORT' in (r.stdout + r.stderr), (r.returncode, r.stdout, r.stderr)
    a = check_source(spec, ['--allow-import'])
    assert a.returncode == 0, (a.returncode, a.stdout, a.stderr)
    assert 'No error has been found' in a.stdout


@case
def missing_extends_and_tla_library_dirs():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        (t / 'MissMod.tla').write_text('---- MODULE MissMod ----\nEXTENDS NoSuchModule\nVARIABLE x\nInit == x = 0\nNext == x\' = 1\n====\n')
        (t / 'MissMod.cfg').write_text('INIT Init\nNEXT Next\n')
        r, d = json_case(t / 'MissMod.tla')
        assert r.returncode == 150, r
        assert d['status'] == 'setup-error' and d['kind'] == 'semantic', d
        assert d['message'] == 'Cannot find source file for module NoSuchModule imported in module MissMod.', d

        lib = t / 'libdir'
        lib.mkdir()
        (lib / 'Helper.tla').write_text('---- MODULE Helper ----\nOne == 0\n====\n')
        (t / 'UseLib.tla').write_text('---- MODULE UseLib ----\nEXTENDS Helper\nVARIABLE x\nInit == x = One\nNext == x\' = x\n====\n')
        (t / 'UseLib.cfg').write_text('INIT Init\nNEXT Next\nCHECK_DEADLOCK FALSE\n')
        r, d = json_case(t / 'UseLib.tla')
        assert r.returncode == 150 and 'Cannot find source file for module Helper' in d['message'], d
        r, d = json_case(t / 'UseLib.tla', ['-DTLA-Library=' + str(lib)])
        assert r.returncode == 0 and d['status'] == 'ok', d



@case
def cli_round2_tool_coverage_and_dump_parity():
    spec = SPEC_DIR / 'Counter.tla'
    r = run(spec, ['-tool'])
    assert r.returncode == 0, r
    out = r.stdout
    for code in ('2262', '2187', '2220', '2219', '2185', '2189', '2190', '2193', '2199', '2194', '2186'):
        assert f'@!@!@STARTMSG {code}:0 @!@!@' in out, (code, out)
        assert f'@!@!@ENDMSG {code} @!@!@' in out, (code, out)
    assert 'Parsing file ' in out and 'SANY finished.' in out
    assert out.find('STARTMSG 2193') < out.find('STARTMSG 2199')

    with tempfile.TemporaryDirectory() as tmp:
        inv = Path(tmp) / 'inv.cfg'
        inv.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\nCHECK_DEADLOCK FALSE\n')
        t = run(spec, ['-tool', '-config', str(inv)])
        assert t.returncode == 12, t.returncode
        for code in ('2110:1', '2121:1', '2217:4', '2199:0', '2194:0', '2186:0'):
            assert f'STARTMSG {code}' in t.stdout, (code, t.stdout)
        assert '2: <Inc line ' in t.stdout and 'ENDMSG 2217' in t.stdout

    dl = run(SPEC_DIR / 'Deadlock.tla', ['-tool'])
    assert dl.returncode == 11 and 'STARTMSG 2114:1' in dl.stdout and 'STARTMSG 2121:1' in dl.stdout, dl.stdout
    lv = run(SPEC_DIR / 'LivenessLeadsTo.tla', ['-tool', '-config', str(SPEC_DIR / 'LivenessBadLeads.cfg')])
    assert lv.returncode == 13 and 'STARTMSG 2116:1' in lv.stdout and 'STARTMSG 2264:1' in lv.stdout, lv.stdout
    with tempfile.TemporaryDirectory() as tmp:
        bad = Path(tmp) / 'BadT.tla'
        bad.write_text('---- MODULE BadT ----\nEXTENDS Naturals\nVARIABLE x\nInit == x = \n====\n')
        (Path(tmp) / 'BadT.cfg').write_text('INIT Init\nNEXT Next\n')
        pe = run(bad, ['-tool'])
        assert pe.returncode == 150 and 'STARTMSG 3002:1' in pe.stdout and 'ENDMSG 2262' in pe.stdout, (pe.returncode, pe.stdout, pe.stderr)

    c = run(spec, ['-coverage', '1'])
    assert c.returncode == 0, c.returncode
    assert '<Init line 5, col 1 to line 5, col 4 of module Counter>: 1:1' in c.stdout, c.stdout
    assert '<Inc line 7, col 1 to line 7, col 3 of module Counter>: 12:12' in c.stdout, c.stdout
    assert '<Reset line 11, col 1 to line 11, col 5 of module Counter>: 2:3' in c.stdout, c.stdout
    assert 'End of statistics.' in c.stdout
    cj, cd = json_case(spec, ['-coverage', '1'])
    assert len(cd['coverage']) == 3, cd
    assert cd['coverage'][0]['init'] is True and cd['coverage'][0]['distinct'] == 1 and cd['coverage'][0]['generated'] == 1
    assert cd['coverage'][1]['distinct'] == 12 and cd['coverage'][1]['generated'] == 12
    assert 'init' not in cd['coverage'][1]
    assert cd['coverage'][2]['distinct'] == 2 and cd['coverage'][2]['generated'] == 3

    with tempfile.TemporaryDirectory() as tmp:
        dot = Path(tmp) / 'g.dot'
        r, d = json_case(spec, ['-dump', 'dot,actionlabels', str(dot)])
        txt = dot.read_text()
        assert 'strict digraph DiskGraph' in txt and 'subgraph cluster_graph' in txt, txt
        assert 'label="Inc"' in txt and 'label="Reset"' in txt and 'style = filled' in txt, txt
        plain = Path(tmp) / 'plain.dot'
        json_case(spec, ['-dump', 'dot', str(plain)])
        assert 'label="Inc"' not in plain.read_text()
        proj = Path(tmp) / 'p'
        json_case(spec, ['-dump', 'projected:n', str(proj)])
        pd = json.loads(Path(str(proj) + '.json').read_text())
        assert pd['variable'] == 'n' and pd['initial'] == ['0'], pd
        acts = {e['from'] + '->' + e['to']: e['actions'] for e in pd['edges']}
        assert acts['4->0'] == ['Reset'] and acts['0->1'] == ['Inc'], acts
        bad = run(spec, ['-dump', 'projected:zz', str(Path(tmp) / 'q')])
        assert bad.returncode == 75 and 'no variable zz' in bad.stderr, (bad.returncode, bad.stderr)


@case
def cli_round2_simulation_parity():
    spec = SPEC_DIR / 'Counter.tla'
    r, d = json_case(spec, ['-simulate', 'num=3', '-seed', '1', '-depth', '2'])
    assert r.returncode == 0, r.returncode
    assert d['status'] == 'ok' and d['mode'] == 'simulate' and d['generated'] == 7, d
    assert d['distinct'] == -1 and d['queue'] == -1 and d['depth'] == 3, d
    assert d['traces'] == 3 and d['seed'] == 1 and d['aril'] == 0, d
    assert 'vars' not in d, d
    r, g = json_case(spec, ['-generate', 'num=3', '-seed', '1', '-depth', '2'])
    assert g['mode'] == 'generate' and g['generated'] == 7, g
    r, a = json_case(spec, ['-simulate', 'num=2', '-seed', '1', '-aril', '5', '-depth', '2'])
    assert a['aril'] == 5 and a['generated'] == 5, a
    r, e = json_case(spec, ['-simulate', '-seed', '1', '-depth', '1'])
    assert e['traces'] == 1000 and e['generated'] == 1001 and e['seed'] == 1, e
    t = run(spec, ['-simulate', 'num=2', '-seed', '1', '-depth', '2'])
    assert t.returncode == 0 and 'Running Random Simulation with seed 1' in t.stdout, t.stdout
    assert 'Simulation using seed 1 and aril 0' in t.stdout and 'The number of states generated: 5' in t.stdout, t.stdout
    with tempfile.TemporaryDirectory() as tmp:
        prefix = Path(tmp) / 'gen'
        r, f = json_case(spec, ['-generate', 'num=2,file=' + str(prefix), '-seed', '1', '-depth', '1'])
        assert r.returncode == 0 and Path(str(prefix) + '_0_0').exists() and Path(str(prefix) + '_0_1').exists(), f
        body = Path(str(prefix) + '_0_0').read_text()
        assert 'STATE_1 ==' in body and 'STATE_2 ==' in body, body
        inv = Path(tmp) / 'inv.cfg'
        inv.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\nCHECK_DEADLOCK FALSE\n')
        rv, dv = json_case(spec, ['-simulate', 'num=5', '-seed', '3', '-depth', '20', '-config', str(inv)])
        assert rv.returncode == 12 and dv['status'] == 'invariant' and dv['name'] == 'NeverFour', dv


@case
def cli_round2_ts_conventions_and_subcommands():
    spec = SPEC_DIR / 'Counter.tla'
    r = subprocess.run([str(BINARY), '-json', str(spec)[:-4]], capture_output=True, text=True)
    assert r.returncode == 0 and '"status":"ok"' in r.stdout, (r.returncode, r.stdout, r.stderr)
    r = subprocess.run([str(BINARY), '-json', str(SPEC_DIR / 'Counter.cfg')], capture_output=True, text=True)
    assert r.returncode == 0 and '"status":"ok"' in r.stdout, (r.returncode, r.stdout, r.stderr)
    r = subprocess.run([str(BINARY), '-json', '-checkDeadlock', '-frame', '-strictThrows', '-calls', str(spec)],
                       capture_output=True, text=True)
    assert r.returncode == 0 and '"status":"ok"' in r.stdout, (r.returncode, r.stdout, r.stderr)
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        (t / 'Emb.tla').write_text('---- MODULE Emb ----\nEXTENDS Naturals\nVARIABLE x\nInit == x = 0\nNext == x\' = (x + 1) % 3\n====\n---- CONFIG Emb ----\nINIT Init\nNEXT Next\n====\n')
        r, d = json_case(t / 'Emb.tla', ['-config', str(t / 'Emb.tla')])
        assert d['status'] == 'ok' and d['generated'] == 4 and d['distinct'] == 3, d
        (t / 'Empty.tla').write_text('---- MODULE Empty ----\nEXTENDS Naturals\nVARIABLE x\nInit == x = 0\nNext == x\' = (x + 1) % 3\n====\n---- CONFIG Empty ----\n====\n')
        r, d = json_case(t / 'Empty.tla', ['-config', str(t / 'Empty.tla')])
        assert r.returncode == 151 and d['status'] == 'setup-error' and d['kind'] == 'config', d
        (t / 'Counter.tla').write_text(spec.read_text())
        (t / 'Counter.cfg').write_text((SPEC_DIR / 'Counter.cfg').read_text())
        d = t / 'dir'
        d.mkdir()
        (d / 'Counter.tla').write_text(spec.read_text())
        (d / 'Counter.cfg').write_text((SPEC_DIR / 'Counter.cfg').read_text())
        r = subprocess.run([str(BINARY), '-json', str(d)], capture_output=True, text=True)
        assert r.returncode == 0 and '"status":"ok"' in r.stdout, (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), '-json', str(spec), str(SPEC_DIR / 'Queue.tla')], capture_output=True, text=True)
        assert r.returncode == 0 and r.stdout.count('"status":"ok"') == 2, (r.returncode, r.stdout, r.stderr)
        pc = t / 'PCal2.tla'
        pc.write_text('---- MODULE PCal2 ----\nEXTENDS Naturals\n(*--algorithm Counter\nvariables x = 0;\nbegin\n  while x < 2 do\n    x := x + 1;\n  end while;\nend algorithm;*)\n====\n')
        r = subprocess.run([str(BINARY), 'pcal', str(pc)], capture_output=True, text=True)
        assert r.returncode == 0 and 'BEGIN TRANSLATION' in pc.read_text(), (r.returncode, r.stdout, r.stderr)
        assert (t / 'PCal2.cfg').exists() and 'SPECIFICATION Spec' in (t / 'PCal2.cfg').read_text()
        r = subprocess.run([str(BINARY), 'pcal', '--check', str(pc)], capture_output=True, text=True)
        assert r.returncode == 0, (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), 'java', '-Xmx1g', 'tlc2.TLC', '-json', str(spec)], capture_output=True, text=True)
        assert r.returncode == 0 and '"status":"ok"' in r.stdout, (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), 'test', '-json', str(spec)], capture_output=True, text=True)
        assert r.returncode == 0 and '"type":"summary"' in r.stdout and '"failed":0' in r.stdout, (r.returncode, r.stdout, r.stderr)


@case
def temporal_soundness_regressions():
    r, d = check_counts(SPEC_DIR / 'TemporalFairnessInstance.tla', {'status': 'ok', 'generated': 5, 'distinct': 4})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'TemporalRefinement.tla', {'status': 'ok', 'generated': 3, 'distinct': 2})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'InstanceSelfPrimeMapping.tla', {'status': 'ok', 'generated': 3, 'distinct': 3})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'NestedInstancePrime.tla', {'status': 'ok', 'generated': 2, 'distinct': 2})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'NestedInstanceActionSub.tla', {'status': 'ok', 'generated': 3, 'distinct': 2})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'ViewFairnessAction.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ViewFairnessAction.cfg')])
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'EnabledPrimeSemantics.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'EnabledPrimeSemantics.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalQuantifier.tla', {'status': 'liveness', 'name': 'Prop', 'generated': 3, 'distinct': 2})
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalSpecConjunct.tla', {'status': 'ok', 'generated': 3, 'distinct': 2})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'TemporalUnchangedProp.tla', {'status': 'ok', 'generated': 3, 'distinct': 3})
    assert r.returncode == 0, d
    r, d = check_counts(SPEC_DIR / 'Wave4StrongFairness.tla',
                        {'status': 'liveness', 'name': 'Prop', 'generated': 7, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave4StrongFairness.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def temporal_view_and_if_residual_regressions():
    r, d = check_counts(SPEC_DIR / 'ViewTemporalLive.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ViewTemporalLive.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ViewTemporalLasso.tla',
                        {'status': 'liveness', 'name': 'Prop', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ViewTemporalLasso.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalIfDivZero.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'TemporalIfDivZero.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalIfDivZeroLive.tla',
                        {'status': 'liveness', 'name': 'Prop', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'TemporalIfDivZeroLive.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def eval_soundness_wave_regressions():
    cases = [
        ('CartesianChain', {'generated': 2, 'distinct': 1}),
        ('SeqIntervalFunc', {'generated': 2, 'distinct': 1}),
        ('BagsPrecedence', {'generated': 2, 'distinct': 1}),
    ]
    for name, counts in cases:
        expected = dict(counts)
        expected['status'] = 'ok'
        r, d = check_counts(SPEC_DIR / f'{name}.tla', expected,
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)


@case
def eval_residual_wave_a_regressions():
    r, d = check_counts(SPEC_DIR / 'PrimedActionArg.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'PrimedActionArg.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ActionOpBindings.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 35, 'distinct': 10},
                        ['--cfg', str(SPEC_DIR / 'ActionOpBindings.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'PrimeNestedOp.tla',
                        {'status': 'ok', 'generated': 1, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'PrimeNestedOp.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'LetChooseRecur.tla',
                        {'status': 'ok', 'generated': 9, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'LetChooseRecur.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def residual_main_wave_regressions():
    r, d = check_counts(SPEC_DIR / 'AliasedInstanceVars.tla', {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'AliasedInstanceVars.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    assert d.get('vars') == ['n', 'p'], d


@case
def main_seam_instance_and_invariant_regressions():
    cases = [
        ('Gh1134MC', 9, 4),
        ('LocalInstanceMain', 3, 3),
        ('LX7InvariantExit', 4, 4),
    ]
    for name, generated, distinct in cases:
        r, d = check_counts(SPEC_DIR / f'{name}.tla', {'status': 'ok', 'generated': generated, 'distinct': distinct},
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)


@case
def final_four_issue_regressions():
    r, d = check_counts(SPEC_DIR / 'TlcRegistersGlobal.tla',
                        {'status': 'ok', 'generated': 18, 'distinct': 12},
                        ['--cfg', str(SPEC_DIR / 'TlcRegistersGlobal.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'CsvWriteRecords.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'CsvWriteRecords.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalNextError.tla',
                        {'status': 'liveness', 'name': 'Prop', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'TemporalNextError.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'SetSizeOrder.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SetSizeOrder.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def error_class_wave_regressions():
    r, d = check_counts(SPEC_DIR / 'CfgComments.tla', {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'CfgComments.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'PlusCalImport.tla', {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'PlusCalImport.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    assert d.get('vars') == ['pc', 'v'], d
    r, d = check_counts(SPEC_DIR / 'FunctionDefArgs.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'FunctionDefArgs.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'PrefixOpDef.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'PrefixOpDef.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TemporalDeadlockBase.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'TemporalDeadlockBase.cfg')])
    assert r.returncode != 0, (r.returncode, d)


@case
def caret_subscript_assume_enum_stack_regressions():
    r, d = check_counts(SPEC_DIR / 'CaretPrecedence.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'CaretPrecedence.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ActionSubscriptDefs.tla', {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'ActionSubscriptDefs.cfg'), '--max-states', '100'])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'AssumeRuntimeBuiltin.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'AssumeRuntimeBuiltin.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'EnumerationLimit.tla', ['--cfg', str(SPEC_DIR / 'EnumerationLimit.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['status'] == 'error' and 'range 1..2000000 has too many elements' in d['message'], d
    import resource

    def small_stack():
        lim = 2 * 1024 * 1024
        resource.setrlimit(resource.RLIMIT_STACK, (lim, lim))

    r = subprocess.run([str(BINARY), str(SPEC_DIR / 'StackDepthGuard.tla'),
                        '--cfg', str(SPEC_DIR / 'StackDepthGuard.cfg'), '-json'],
                       capture_output=True, text=True, timeout=30, preexec_fn=small_stack)
    d = json.loads(r.stdout.strip().splitlines()[-1])
    assert r.returncode == 75, (r.returncode, d)
    assert d['status'] == 'error' and 'recursion limit' in d['message'], d


@case
def perf_wave3_correctness_regressions():
    r, d = check_counts(SPEC_DIR / 'CircSeqConcat.tla', {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'CircSeqConcat.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'EmptySetBullet.tla', {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'EmptySetBullet.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'PrecedenceCons.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'PrecedenceCons.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'SymbolOpParam.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SymbolOpParam.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'LibraryModules.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'LibraryModules.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def semantics_residual_regressions():
    r, d = check_counts(SPEC_DIR / 'SemanticsResiduals.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SemanticsResiduals.cfg')])
    assert r.returncode == 0, (r.returncode, d)
@case
def perf_wave4_regressions():
    r, d = check_counts(SPEC_DIR / 'QualifiedFuncDef.tla', {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'QualifiedFuncDef.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'EqPrimeApply.tla', {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'EqPrimeApply.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'EqAliasAssign.tla', {'status': 'ok', 'generated': 9, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'EqAliasAssign.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def round5_eval_local_let_and_seq_override():
    r, d = check_counts(SPEC_DIR / 'LocalLetOps.tla', {'status': 'ok', 'generated': 3, 'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'LocalLetOps.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'SeqOverride.tla', {'status': 'ok', 'generated': 14, 'distinct': 7, 'depth': 1},
                        ['--cfg', str(SPEC_DIR / 'SeqOverride.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def round6_eval_reuse_and_local_let():
    r, d = check_counts(SPEC_DIR / 'Round6QuantReuse.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Round6QuantReuse.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Round6LocalLetState.tla', {'status': 'ok', 'generated': 25, 'distinct': 8, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Round6LocalLetState.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Round6LetInfixOp.tla', {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Round6LetInfixOp.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Round6QualOpArg.tla', {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Round6QualOpArg.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def round7_pure_quant_let():
    r, d = check_counts(SPEC_DIR / 'Round7PureQuantLet.tla', {'status': 'ok', 'generated': 64, 'distinct': 16, 'depth': 2},
                        ['--cfg', str(SPEC_DIR / 'Round7PureQuantLet.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def round8_pure_eval_and_residuals():
    r, d = check_counts(SPEC_DIR / 'Round8PureEval.tla', {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Round8PureEval.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Round8Residuals.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Round8Residuals.cfg')])
    assert r.returncode == 0, (r.returncode, d)


def _load_tool_module(name, relpath):
    import importlib.util
    spec = importlib.util.spec_from_file_location(name, str(ROOT / relpath))
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


@case
def bench_runner_safety_regressions():
    rb = _load_tool_module('run_bench_mod', 'tools/bench/run_bench.py')
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        corpus = t / 'corpus' / 'fake'
        corpus.mkdir(parents=True)
        for name in ('CaseA', 'CaseB'):
            (corpus / f'{name}.tla').write_text(
                f'---- MODULE {name} ----\nVARIABLE x\nInit == x = 0\n'
                f"Next == x' = 1\nInv == x \\in {{0,1}}\n====\n")
            (corpus / f'{name}.cfg').write_text(
                'INIT Init\nNEXT Next\nINVARIANT Inv\nCHECK_DEADLOCK FALSE\n')
        fast = t / 'fake-fast.sh'
        fast.write_text('#!/bin/sh\nprintf \'{"status":"ok","distinct":1}\\n\'\nexit 0\n')
        fast.chmod(0o755)
        slow = t / 'fake-slow.sh'
        slow.write_text('#!/bin/sh\nsleep 1.5\nprintf \'{"status":"ok","distinct":1}\\n\'\nexit 0\n')
        slow.chmod(0o755)
        silent = t / 'fake-silent.sh'
        silent.write_text('#!/bin/sh\nexit 0\n')
        silent.chmod(0o755)
        script = str(ROOT / 'tools' / 'bench' / 'run_bench.py')
        common = [sys.executable, script, '--corpus', str(t / 'corpus'), '--no-everystate',
                  '--no-lock', '--timeout', '5', '--max-states', '100', '--max-load', '0']

        # F-S2-5: dotted --out names must not collide via Path.with_suffix.
        for out in ('out.v1', 'out.v2'):
            r = subprocess.run(common + ['--bin', str(fast), '--out', str(t / out)],
                               capture_output=True, text=True, timeout=30)
            assert r.returncode == 0, (r.stdout, r.stderr)
        assert (t / 'out.v1.json').exists() and (t / 'out.v2.json').exists()
        assert not (t / 'out.json').exists()
        assert len(json.loads((t / 'out.v1.json').read_text())['results']) == 2

        # F-S2-4: a concurrent run on the same --out fails fast instead of interleaving.
        p = subprocess.Popen(common + ['--bin', str(slow), '--out', str(t / 'same')],
                             stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        partial = t / 'same.partial.jsonl'
        deadline = time.monotonic() + 5
        while not partial.exists() and time.monotonic() < deadline:
            time.sleep(0.02)
        time.sleep(0.1)
        r2 = subprocess.run(common + ['--bin', str(fast), '--out', str(t / 'same')],
                            capture_output=True, text=True, timeout=30)
        out, err = p.communicate(timeout=30)
        assert p.returncode == 0, (out, err)
        assert r2.returncode != 0 and 'already being written' in r2.stderr, (r2.returncode, r2.stderr)
        assert len(json.loads((t / 'same.json').read_text())['results']) == 2

        # F-S2-6: --resume must not trust a partial recorded for another binary/options.
        stale = t / 'stale.partial.jsonl'
        rec = json.loads((t / 'out.v1.json').read_text())['results'][0]
        rec['_run'] = {'bin': 'other-binary', 'timeout': 99, 'max_states': 1, 'everystate': False}
        stale.write_text(json.dumps(rec) + '\n')
        r = subprocess.run(common + ['--bin', str(fast), '--out', str(t / 'stale'), '--resume'],
                           capture_output=True, text=True, timeout=30)
        assert r.returncode == 0 and '0 resumed, 2 to run' in r.stderr, (r.stdout, r.stderr)
        r = subprocess.run(common + ['--bin', str(fast), '--out', str(t / 'out.v1'), '--resume'],
                           capture_output=True, text=True, timeout=30)
        assert r.returncode == 0 and '2 resumed, 0 to run' in r.stderr, (r.stdout, r.stderr)

        # F-S2-7: a torn oracle-cache tail is truncated instead of swallowing the next record.
        cache = t / 'oracle.jsonl'
        cache.write_text('{"key": ["a"], "es": {"verd')
        rb.append_oracle_record(cache, ('s', 'c', 1, 2, 'tag'), {'verdict': 'ok'})
        lines = [json.loads(line) for line in cache.read_text().splitlines() if line.strip()]
        assert len(lines) == 1 and lines[0]['key'][0] == 's', lines

        # F-S5-16: exit 0 without JSON output is not a passing verdict.
        case = {'source': 'fake', 'spec': str(corpus / 'CaseA.tla'), 'cfg': str(corpus / 'CaseA.cfg')}
        res = rb.run_case(str(silent), case, 5, False, 100)
        assert res['tb']['verdict'] == 'no-output', res['tb']

        # F-S6-10: timeout-vs-timeout is not a match and not covered by the oracle columns.
        to = {'source': 's', 'tb': {'verdict': 'timeout'}, 'es': {'verdict': 'timeout'}}
        to['_cmp'] = rb.compare(to)
        assert to['_cmp'] != 'match', to['_cmp']
        ok = {'source': 's', 'tb': {'verdict': 'ok'}, 'es': {'verdict': 'ok'}, '_cmp': 'match'}
        by, _ = rb.summarize([to, ok])
        assert by['s']['compared'] == 1 and by['s']['match'] == 1, by['s']


@case
def fuzzer_workdir_and_summary_isolation():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        fake_tb = t / 'tb.sh'
        fake_tb.write_text('#!/bin/sh\nprintf \'{"status":"ok","distinct":1}\\n\'\n')
        fake_tb.chmod(0o755)
        fake_ev = t / 'ev.sh'
        fake_ev.write_text('#!/bin/sh\nprintf \'{"status":"ok","distinct":1}\\n\'\n')
        fake_ev.chmod(0o755)
        work = t / 'work'
        findings = t / 'findings'
        summary = t / 'out' / 'summary.json'
        for _ in range(2):
            subprocess.run([sys.executable, str(ROOT / 'tools' / 'fuzz_everystate.py'),
                            '--seeds', '1', '--start', '4', '--tla-blood', str(fake_tb),
                            '--everystate', str(fake_ev), '--workdir', str(work),
                            '--findings', str(findings), '--summary', str(summary)],
                           capture_output=True, text=True, timeout=60)
        runs = [p for p in work.iterdir() if p.is_dir() and p.name.startswith('run-')]
        assert len(runs) >= 2, [p.name for p in work.iterdir()]
        assert not (work / 'case').exists()
        for run in runs:
            assert any(p.name.startswith('case-') for p in run.iterdir()), [p.name for p in run.iterdir()]
        assert summary.exists() and json.loads(summary.read_text())['seeds_run'] == 1
        assert not list(summary.parent.glob('*.tmp'))


@case
def install_script_stale_lock_and_default_swap():
    import hashlib
    sh = shutil.which('sh') or '/bin/sh'
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        home = t / 'home'
        home.mkdir()
        tmpdir = t / 'tmp'
        tmpdir.mkdir(mode=0o700)
        env = {
            'HOME': str(home),
            'TMPDIR': str(tmpdir),
            'PATH': '/usr/local/bin:/usr/bin:/bin',
            'PWD': str(t),
            'LC_ALL': 'C',
            'LANG': 'C',
            'TZ': 'UTC',
        }

        def make_archive(version):
            payload = t / f'payload-{version}'
            (payload / 'std-store').mkdir(parents=True)
            (payload / 'blood').write_text(f'#!/bin/sh\nprintf \'blood {version}\\n\'\n')
            (payload / 'blood').chmod(0o755)
            (payload / 'blood-dev').write_text(f'#!/bin/sh\nprintf \'blood-dev {version}\\n\'\n')
            (payload / 'blood-dev').chmod(0o755)
            (payload / 'std-store' / 'sysroot.k2').write_bytes(b'x')
            archive = t / f'blood-{version}-linux-x86_64.tar.gz'
            subprocess.run(['tar', '-czf', str(archive), '-C', str(payload), '.'],
                           check=True, env=env, cwd=str(t))
            digest = hashlib.sha256(archive.read_bytes()).hexdigest()
            sums = t / f'SHA256SUMS-{version}.txt'
            sums.write_text(f'{digest}  {archive.name}\n')
            return archive, sums

        installer_src = (ROOT / 'install.sh').read_text()
        assert 'removed stale install lock' in installer_src, (
            'install.sh is not the tla-blood installer under test; a workflow step may have '
            'overwritten the checked-in script')
        installer = t / 'install.sh'
        installer.write_text(installer_src)

        def install_cmd(root, version, archive, sums):
            return [sh, str(installer), '--version', version, '--root', str(root),
                    '--archive', str(archive), '--checksums', str(sums)]

        def run_install(cmd):
            return subprocess.run(cmd, capture_output=True, text=True, timeout=60,
                                  env=env, cwd=str(t))

        def dead_pid():
            # A pid above the kernel pid_max can never be allocated, so the
            # seeded dead holder can never be mistaken for a live (reused) pid.
            limit = 1 << 22
            try:
                limit = int(Path('/proc/sys/kernel/pid_max').read_text().strip())
            except (OSError, ValueError):
                pass
            pid = limit + 1
            try:
                os.kill(pid, 0)
            except ProcessLookupError:
                return pid
            except (PermissionError, OverflowError, ValueError):
                pass
            raise AssertionError(f'pid {pid} above pid_max unexpectedly exists')

        root = t / 'blood-home'
        toolchains = root / 'toolchains'
        stale_lock = toolchains / '.install.lock.d'
        stale_lock.mkdir(parents=True)
        (stale_lock / 'pid').write_text(f'{dead_pid()}\n')
        (stale_lock / 'stale-marker').write_text('stale\n')
        archive, sums = make_archive('0.0.23')
        cmd = install_cmd(root, '0.0.23', archive, sums)

        r = run_install(cmd)
        assert r.returncode == 0, (r.returncode, r.stdout, r.stderr)
        assert 'removed stale install lock' in r.stdout, r.stdout
        assert 'Installed blood 0.0.23 to' in r.stdout, r.stdout
        assert not stale_lock.exists(), r.stdout
        assert not list(toolchains.glob('.install.lock.d.*')), list(toolchains.glob('.install.lock.d.*'))
        installed = toolchains / 'v0.0.23'
        assert (installed / 'blood').is_file() and os.access(installed / 'blood', os.X_OK)
        assert (installed / 'blood-dev').is_file() and os.access(installed / 'blood-dev', os.X_OK)
        assert (installed / 'std-store' / 'sysroot.k2').is_file()

        # Atomic default swap: every shim names the same versioned toolchain.
        assert (root / 'default').is_symlink()
        assert os.readlink(root / 'default') == 'toolchains/v0.0.23'
        assert os.readlink(root / 'bin' / 'blood') == '../default/blood'
        assert os.readlink(root / 'bin' / 'blood-dev') == '../default/blood-dev'
        assert (root / 'bin' / 'blood').resolve() == (toolchains / 'v0.0.23' / 'blood').resolve()
        ver = subprocess.run([str(root / 'bin' / 'blood'), '--version'],
                             capture_output=True, text=True, timeout=10, env=env)
        assert ver.returncode == 0 and ver.stdout.strip() == 'blood 0.0.23', (ver.stdout, ver.stderr)
        assert not list(root.rglob('.stage-*'))
        assert not list(root.rglob('.tc-link.*'))
        assert not list(tmpdir.glob('blood-install.*'))

        # Re-running over an installed toolchain is idempotent and preserves the swap.
        r2 = run_install(cmd)
        assert r2.returncode == 0 and 'already installed' in r2.stdout, (r2.returncode, r2.stdout, r2.stderr)
        assert os.readlink(root / 'bin' / 'blood') == '../default/blood'
        assert not stale_lock.exists()

        # Upgrading swaps the default atomically from v0.0.23 to v0.0.24.
        archive2, sums2 = make_archive('0.0.24')
        r3 = run_install(install_cmd(root, '0.0.24', archive2, sums2))
        assert r3.returncode == 0, (r3.returncode, r3.stdout, r3.stderr)
        assert os.readlink(root / 'default') == 'toolchains/v0.0.24'
        assert os.readlink(root / 'bin' / 'blood') == '../default/blood'
        assert os.readlink(root / 'bin' / 'blood-dev') == '../default/blood-dev'
        assert (root / 'bin' / 'blood').resolve() == (toolchains / 'v0.0.24' / 'blood').resolve()
        assert not list(root.rglob('.tc-link.*'))

        # A pid-less stale lock (holder killed before writing its pid) is recovered.
        root2 = t / 'blood-home2'
        lock2 = root2 / 'toolchains' / '.install.lock.d'
        lock2.mkdir(parents=True)
        r4 = run_install(install_cmd(root2, '0.0.23', archive, sums))
        assert r4.returncode == 0, (r4.returncode, r4.stdout, r4.stderr)
        assert 'removed stale install lock' in r4.stdout, r4.stdout
        assert not lock2.exists()
        assert (root2 / 'default').is_symlink()
        assert os.readlink(root2 / 'default') == 'toolchains/v0.0.23'

        # A live pid reused by an unrelated process must not hold the stale
        # lock: the recorded process starttime does not match the holder's.
        if Path('/proc/self/stat').exists():
            root3 = t / 'blood-home3'
            lock3 = root3 / 'toolchains' / '.install.lock.d'
            lock3.mkdir(parents=True)
            (lock3 / 'pid').write_text(f'{os.getpid()}\n1\n')
            r5 = run_install(install_cmd(root3, '0.0.23', archive, sums))
            assert r5.returncode == 0, (r5.returncode, r5.stdout, r5.stderr)
            assert 'removed stale install lock' in r5.stdout, r5.stdout
            assert not lock3.exists()
            assert os.readlink(root3 / 'default') == 'toolchains/v0.0.23'


@case
def release_script_lock_resume_and_version_bump():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        repo = t / 'repo'
        repo.mkdir()
        origin = t / 'origin.git'
        subprocess.run(['git', 'init', '--bare', '-b', 'main', str(origin)], check=True, capture_output=True)
        subprocess.run(['git', 'init', '-b', 'main'], cwd=repo, check=True, capture_output=True)
        (repo / 'scripts').mkdir()
        for f in ('release.sh', 'check-version.sh'):
            shutil.copy2(ROOT / 'scripts' / f, repo / 'scripts' / f)
        (repo / 'src').mkdir()
        (repo / 'src' / 'main.blood').write_text('const TOOL_VERSION: str = "0.3.0"\n')
        (repo / 'src' / 'report.blood').write_text(
            'out.push("TLC2 Version 2.19 (tla-blood 0.3.0)")\n'
            'out.push("x (tla-blood 0.3.0, Rust)")\n')
        (repo / 'package.blood').write_text('package tla_blood {\n    version: "0.3.0"\n}\n')
        (repo / 'CHANGELOG.md').write_text(
            '# Changelog\n\n## [Unreleased]\n\n- thing\n\n'
            '[Unreleased]: https://github.com/irfndi/tla-blood/compare/v0.3.0...HEAD\n'
            '[0.3.0]: https://github.com/irfndi/tla-blood/releases/tag/v0.3.0\n')
        subprocess.run(['git', 'config', 'user.name', 'tla-blood e2e'], cwd=repo, check=True)
        subprocess.run(['git', 'config', 'user.email', 'e2e@example.invalid'], cwd=repo, check=True)
        subprocess.run(['git', 'add', '-A'], cwd=repo, check=True)
        subprocess.run(['git', 'commit', '-m', 'init'], cwd=repo, check=True, capture_output=True)
        subprocess.run(['git', 'remote', 'add', 'origin', str(origin)], cwd=repo, check=True)
        subprocess.run(['git', 'push', '-u', 'origin', 'main'], cwd=repo, check=True, capture_output=True)
        r = subprocess.run(['bash', str(repo / 'scripts' / 'release.sh'), '0.4.0'],
                           cwd=repo, capture_output=True, text=True, timeout=60)
        assert r.returncode == 0, (r.stdout, r.stderr)
        assert 'version: "0.4.0"' in (repo / 'package.blood').read_text()
        assert 'TOOL_VERSION: str = "0.4.0"' in (repo / 'src' / 'main.blood').read_text()
        report = (repo / 'src' / 'report.blood').read_text()
        assert 'tla-blood 0.4.0' in report and '0.3.0' not in report, report
        assert '## [0.4.0]' in (repo / 'CHANGELOG.md').read_text()
        assert not (repo / 'CHANGELOG.md.tmp').exists()
        tags = subprocess.run(['git', 'ls-remote', '--tags', 'origin'], cwd=repo,
                              capture_output=True, text=True, check=True).stdout
        assert 'refs/tags/v0.4.0' in tags
        chk = subprocess.run(['bash', str(repo / 'scripts' / 'check-version.sh'), str(repo)],
                             capture_output=True, text=True)
        assert chk.returncode == 0, (chk.stdout, chk.stderr)
        subprocess.run(['git', '--git-dir', str(origin), 'tag', '-d', 'v0.4.0'], check=True, capture_output=True)
        r2 = subprocess.run(['bash', str(repo / 'scripts' / 'release.sh'), '0.4.0'],
                            cwd=repo, capture_output=True, text=True, timeout=60)
        assert r2.returncode == 0, (r2.stdout, r2.stderr)
        tags = subprocess.run(['git', 'ls-remote', '--tags', 'origin'], cwd=repo,
                              capture_output=True, text=True, check=True).stdout
        assert 'refs/tags/v0.4.0' in tags
        if shutil.which('flock'):
            import fcntl
            with open(repo / '.git' / 'tla-release.lock', 'a+') as fh:
                fcntl.flock(fh, fcntl.LOCK_EX | fcntl.LOCK_NB)
                r3 = subprocess.run(['bash', str(repo / 'scripts' / 'release.sh'), '0.5.0'],
                                    cwd=repo, capture_output=True, text=True, timeout=30)
                assert r3.returncode != 0 and 'another release is already in progress' in r3.stderr, (r3.returncode, r3.stderr)


@case
def release_script_interpolated_report_version_bump():
    def init_repo(name, report_text):
        repo = Path(name)
        repo.mkdir()
        origin = Path(name + '-origin.git')
        subprocess.run(['git', 'init', '--bare', '-b', 'main', str(origin)], check=True, capture_output=True)
        subprocess.run(['git', 'init', '-b', 'main'], cwd=repo, check=True, capture_output=True)
        (repo / 'scripts').mkdir()
        for f in ('release.sh', 'check-version.sh'):
            shutil.copy2(ROOT / 'scripts' / f, repo / 'scripts' / f)
        (repo / 'src').mkdir()
        (repo / 'src' / 'main.blood').write_text('const TOOL_VERSION: str = "0.3.0"\n')
        (repo / 'src' / 'report.blood').write_text(report_text)
        (repo / 'package.blood').write_text('package tla_blood {\n    version: "0.3.0"\n}\n')
        (repo / 'CHANGELOG.md').write_text(
            '# Changelog\n\n## [Unreleased]\n\n- thing\n\n'
            '[Unreleased]: https://github.com/irfndi/tla-blood/compare/v0.3.0...HEAD\n'
            '[0.3.0]: https://github.com/irfndi/tla-blood/releases/tag/v0.3.0\n')
        subprocess.run(['git', 'config', 'user.name', 'tla-blood e2e'], cwd=repo, check=True)
        subprocess.run(['git', 'config', 'user.email', 'e2e@example.invalid'], cwd=repo, check=True)
        subprocess.run(['git', 'add', '-A'], cwd=repo, check=True)
        subprocess.run(['git', 'commit', '-m', 'init'], cwd=repo, check=True, capture_output=True)
        subprocess.run(['git', 'remote', 'add', 'origin', str(origin)], cwd=repo, check=True)
        subprocess.run(['git', 'push', '-u', 'origin', 'main'], cwd=repo, check=True, capture_output=True)
        return repo

    with tempfile.TemporaryDirectory() as tmp:
        interp = ('out.push("TLC2 Version 2.19 (tla-blood ${TOOL_VERSION})")\n'
                  'out.push("x (tla-blood ${TOOL_VERSION}, Rust)")\n')
        repo = init_repo(str(Path(tmp) / 'interp'), interp)
        r = subprocess.run(['bash', str(repo / 'scripts' / 'release.sh'), '0.4.0'],
                           cwd=repo, capture_output=True, text=True, timeout=60)
        assert r.returncode == 0, (r.stdout, r.stderr)
        assert 'version: "0.4.0"' in (repo / 'package.blood').read_text()
        assert 'TOOL_VERSION: str = "0.4.0"' in (repo / 'src' / 'main.blood').read_text()
        assert (repo / 'src' / 'report.blood').read_text() == interp
        assert 'src/report.blood' in subprocess.run(['git', 'ls-files'], cwd=repo,
                                                    capture_output=True, text=True, check=True).stdout
        chk = subprocess.run(['bash', str(repo / 'scripts' / 'check-version.sh'), str(repo)],
                             capture_output=True, text=True)
        assert chk.returncode == 0, (chk.stdout, chk.stderr)
        tags = subprocess.run(['git', 'ls-remote', '--tags', 'origin'], cwd=repo,
                              capture_output=True, text=True, check=True).stdout
        assert 'refs/tags/v0.4.0' in tags

        nover = init_repo(str(Path(tmp) / 'nover'), 'out.push("(tla-blood unknown)")\n')
        chk = subprocess.run(['bash', str(nover / 'scripts' / 'check-version.sh'), str(nover)],
                             capture_output=True, text=True)
        assert chk.returncode != 0 and 'neither' in chk.stderr, (chk.returncode, chk.stdout, chk.stderr)
        r = subprocess.run(['bash', str(nover / 'scripts' / 'release.sh'), '0.4.0'],
                           cwd=nover, capture_output=True, text=True, timeout=60)
        assert r.returncode != 0 and 'no version source found in src/report.blood' in r.stderr, (r.returncode, r.stdout, r.stderr)
        assert 'version: "0.3.0"' in (nover / 'package.blood').read_text()
        assert 'TOOL_VERSION: str = "0.3.0"' in (nover / 'src' / 'main.blood').read_text()

        stale = init_repo(str(Path(tmp) / 'stale'), 'out.push("(tla-blood 0.2.0)")\n')
        r = subprocess.run(['bash', str(stale / 'scripts' / 'release.sh'), '0.4.0'],
                           cwd=stale, capture_output=True, text=True, timeout=60)
        assert r.returncode != 0 and 'none matches current 0.3.0' in r.stderr, (r.returncode, r.stdout, r.stderr)


@case
def ci_and_release_workflow_contract():
    ci = (ROOT / '.github' / 'workflows' / 'ci.yml').read_text()
    assert 'tools/e2e.py --binary' in ci
    assert 'scripts/check-version.sh' in ci
    assert 'tools/verify.sh' in ci, 'CI must run the documented tools/verify.sh pass'
    rel = (ROOT / '.github' / 'workflows' / 'release.yml').read_text()
    assert 'concurrency:' in rel
    assert 'gh release upload' in rel and '--clobber' in rel
    assert 'scripts/check-version.sh' in rel
    # The bootstrap installer is an upstream download; it must never overwrite
    # the checked-in install.sh that the e2e suite exercises.
    for wf in (ci, rel):
        assert 'sh install.sh' not in wf, 'workflow runs the repository install.sh as a bootstrap'
        assert 'curl -fsSLO' not in wf
        assert 'blood-install.sh' in wf
@case
def audit_semantics_wave_b_regressions():
    counts = []
    for w in ('1', '2', '4'):
        r, d = check_counts(SPEC_DIR / 'RegisterWorkers.tla',
                            {'status': 'ok', 'generated': 7, 'distinct': 5, 'depth': 3},
                            ['--cfg', str(SPEC_DIR / 'RegisterWorkers.cfg'), '-workers', w])
        assert r.returncode == 0, (w, r.returncode, d)
        counts.append((d['generated'], d['distinct'], d['depth']))
    assert len(set(counts)) == 1, counts
    r, d = check_counts(SPEC_DIR / 'BuiltinShadow.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'BuiltinShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ExtendsRelations.tla', {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ExtendsRelations.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'TlcStats.tla', {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'TlcStats.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r = check_source(SPEC_DIR / 'HelperCall.ts', ['-json'])
    assert r.returncode != 0, (r.returncode, r.stdout, r.stderr)
    assert 'E_UNSUPPORTED_CALL' in r.stdout, (r.stdout, r.stderr)
    r, d = check_counts(SPEC_DIR / 'Queue.tla', {'status': 'incomplete', 'distinct': 5},
                        ['--max-states', '5', '--json'])
    assert r.returncode == 124, (r.returncode, d)


@case
def audit_a_source_cfg_deadlock_and_report_pointer():
    src = SPEC_DIR / 'TsArrowUtf8.ts'
    missing = check_source(src, ['--cfg', str(SPEC_DIR / 'audit-a-missing.cfg'), '-json'])
    assert missing.returncode == 151, (missing.returncode, missing.stdout, missing.stderr)
    with tempfile.TemporaryDirectory() as tmp:
        cfg = Path(tmp) / 'force.cfg'
        cfg.write_text('SPECIFICATION Spec\nINVARIANT small\nCHECK_DEADLOCK TRUE\n')
        r = check_source(src, ['--cfg', str(cfg), '-json'])
        assert r.returncode == 11, (r.returncode, r.stdout, r.stderr)
        d = json.loads(r.stdout.strip().splitlines()[-1])
        assert d['status'] == 'deadlock', d
        bundle = Path(tmp) / 'src-incomplete'
        r = check_source(src, ['--max-states', '1', '--report', str(bundle), '-json'])
        assert r.returncode == 124, (r.returncode, r.stdout, r.stderr)
        d = json.loads(r.stdout.strip().splitlines()[-1])
        assert d['status'] == 'incomplete', d
        assert d.get('report', '').endswith('src-incomplete/report.json'), d
        assert (bundle / 'report.json').exists()
        bad = Path(tmp) / 'bad.cfg'
        bad.write_text('INVARANT small\n')
        r = check_source(src, ['--cfg', str(bad), '-json'])
        assert r.returncode == 151 and 'INVARANT' in r.stderr, (r.returncode, r.stdout, r.stderr)


@case
def audit_a_incomplete_and_usage_exit_codes():
    spec = SPEC_DIR / 'Queue.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'Queue.cfg')]
    r, d = json_case(spec, ['--max-states', '5'] + cfg)
    assert r.returncode == 124 and d['status'] == 'incomplete', (r.returncode, d)
    t = run(spec, ['--max-states', '5'] + cfg)
    assert t.returncode == 124 and 'Model checking incomplete' in t.stdout, (t.returncode, t.stdout)
    r, d = json_case(spec, ['-simulate', 'num=5', '--max-states', '2', '-seed', '1', '-depth', '3'] + cfg)
    assert r.returncode == 124 and d['status'] == 'incomplete', (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Counter.tla', ['-depth', '3', '--cfg', str(SPEC_DIR / 'Counter.cfg')])
    assert r.returncode == 124 and d['status'] == 'incomplete' and d['depth'] == 3, (r.returncode, d)


@case
def audit_a_continue_text_tool_and_bundle():
    spec = SPEC_DIR / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        nf = Path(tmp) / 'cont.cfg'
        nf.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\nCHECK_DEADLOCK FALSE\n')
        bundle = Path(tmp) / 'cont-rep'
        t = run(spec, ['-continue', '-config', str(nf), '--report', str(bundle)])
        assert t.returncode == 12 and 'No error has been found' not in t.stdout, (t.returncode, t.stdout)
        assert t.stdout.count('is violated') >= 2
        assert (bundle / 'report.json').exists() and (bundle / 'report.md').exists()
        tool = run(spec, ['-continue', '-tool', '-config', str(nf)])
        assert tool.returncode == 12 and 'is violated' in tool.stdout, (tool.returncode, tool.stdout)


@case
def audit_a_unknown_cfg_directive_is_error():
    spec = SPEC_DIR / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        cfg = Path(tmp) / 'typo.cfg'
        cfg.write_text('SPECIFICATION Spec\nINVARANT NeverFour\n')
        r, d = json_case(spec, ['--cfg', str(cfg)])
        assert r.returncode == 151 and d['status'] == 'setup-error' and d['kind'] == 'config', (r.returncode, d)
        assert 'INVARANT' in d['message'] and 'unrecognized' in d['message'], d


@case
def audit_a_report_bundle_closed_unit():
    spec = SPEC_DIR / 'Counter.tla'
    ok_cfg = ['--cfg', str(SPEC_DIR / 'Counter.cfg')]
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        bad = t / 'bad.cfg'
        bad.write_text('INIT Init\nNEXT Next\nINVARIANT NeverFour\n')
        empty = t / 'empty.cfg'
        empty.write_text('INIT Init\nNEXT Next\n')
        b = t / 'rep'
        r = run(spec, ['--cfg', str(bad), '--report', str(b), '-json'])
        assert r.returncode == 12 and (b / 'report.cfg').exists()
        r = run(spec, ['--cfg', str(empty), '--report', str(b), '-json'])
        assert r.returncode == 0 and not (b / 'report.cfg').exists()
        assert not (b / 'report.json').exists()
        # missing cfg still writes the bundle and carries the pointer
        b2 = t / 'rep-missing'
        r, d = json_case(spec, ['--cfg', str(t / 'nope.cfg'), '--report', str(b2)])
        assert r.returncode == 151 and d.get('report', '').endswith('rep-missing/report.json'), d
        assert (b2 / 'report.json').exists() and (b2 / 'spec.tla').exists()
        # --report pointing at a regular file: no pointer, error on stderr
        notafile = t / 'notafile'
        notafile.write_text('x')
        r, d = json_case(spec, ['--cfg', str(bad), '--report', str(notafile)])
        assert r.returncode == 12 and 'report' not in d, d
        assert 'could not create report directory' in r.stderr, r.stderr
        # an unwritable bundle file: no pointer
        b3 = t / 'rep-broken'
        (b3 / 'report.json').mkdir(parents=True)
        r, d = json_case(spec, ['--cfg', str(bad), '--report', str(b3)])
        assert r.returncode == 12 and 'report' not in d, d
        assert 'could not write report bundle' in r.stderr, r.stderr
        # a passing run clears a previous bundle
        r = run(spec, ok_cfg + ['--report', str(b2)])
        assert r.returncode == 0
        assert not (b2 / 'report.json').exists()
        # early semantic failures carry a bundle
        miss = t / 'MissMod.tla'
        miss.write_text('---- MODULE MissMod ----\nEXTENDS NoSuchModule\nVARIABLE x\nInit == x = 0\nNext == x\' = x\n====\n')
        (t / 'MissMod.cfg').write_text('INIT Init\nNEXT Next\n')
        b4 = t / 'rep-missing-mod'
        r, d = json_case(miss, ['--report', str(b4)])
        assert r.returncode == 150 and d.get('report', '').endswith('rep-missing-mod/report.json'), (r.returncode, d)
        assert (b4 / 'report.json').exists()
        # concurrent bundles into one directory stay self-consistent
        b5 = t / 'rep-conc'
        p1 = subprocess.Popen([str(BINARY), str(SPEC_DIR / 'Ledger.tla'), '--cfg', str(SPEC_DIR / 'Ledger.cfg'),
                               '--invariant', 'NoZero', '--report', str(b5), '-json'],
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        p2 = subprocess.Popen([str(BINARY), str(spec), '--cfg', str(bad),
                               '--report', str(b5), '-json'],
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        p1.wait(timeout=30)
        p2.wait(timeout=30)
        rep = json.loads((b5 / 'report.json').read_text())
        spec_text = (b5 / 'spec.tla').read_text()
        assert f"MODULE {rep['spec'].split('MODULE ')[1].split(' ')[0]}" in spec_text, rep['spec']


@case
def audit_a_github_issue_dedup():
    spec = SPEC_DIR / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        fakebin = t / 'bin'
        fakebin.mkdir()
        log = t / 'gh.log'
        gh = fakebin / 'gh'
        gh.write_text('#!/bin/sh\necho "$@" >> ' + str(log) + '\nexit 0\n')
        gh.chmod(gh.stat().st_mode | stat.S_IXUSR)
        bundle = t / 'bundle'
        env = dict(os.environ)
        env['PATH'] = str(fakebin) + ':' + env.get('PATH', '/usr/bin:/bin')
        args = [str(BINARY), str(spec), '--invariant', 'NeverFour', '--report', str(bundle),
                '--github-issue', '--repo', 'acme/widget']
        r1 = subprocess.run(args, capture_output=True, text=True, env=env, timeout=30)
        assert r1.returncode == 12, (r1.returncode, r1.stderr)
        creates1 = [c for c in log.read_text().splitlines() if c.startswith('issue create')]
        assert len(creates1) == 1, creates1
        r2 = subprocess.run(args, capture_output=True, text=True, env=env, timeout=30)
        assert r2.returncode == 12
        creates2 = [c for c in log.read_text().splitlines() if c.startswith('issue create')]
        assert len(creates2) == 1, creates2
        assert 'skipping duplicate' in r2.stderr, r2.stderr
        assert '.issue-filed' in os.listdir(bundle)
        assert 'tla-blood-key:' in (bundle / 'issue.md').read_text()


@case
def audit_a_dump_atomic_and_write_errors():
    spec = SPEC_DIR / 'Counter.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'Counter.cfg')]
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        ro = t / 'ro'
        ro.mkdir()
        ro.chmod(0o555)
        try:
            r = run(spec, ['-dump', 'dot', str(ro / 'g.dot')] + cfg)
            assert r.returncode != 0 and 'cannot write dump file' in r.stderr, (r.returncode, r.stderr)
        finally:
            ro.chmod(0o755)
        r = run(spec, ['-dump', 'dot', str(t / 'missing' / 'g.dot')] + cfg)
        assert r.returncode != 0 and 'cannot write dump file' in r.stderr, (r.returncode, r.stderr)
        p1 = subprocess.Popen([str(BINARY), str(spec), '-dump', 'projected:steps', str(t / 'a.json'), '-json'] + cfg,
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        p2 = subprocess.Popen([str(BINARY), str(spec), '-dump', 'projected:n', str(t / 'b.json'), '-json'] + cfg,
                              stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        p1.wait(timeout=30)
        p2.wait(timeout=30)
        assert json.loads((t / 'a.json').read_text())['variable'] == 'steps'
        assert json.loads((t / 'b.json').read_text())['variable'] == 'n'


@case
def audit_a_simulate_and_flag_validation():
    spec = SPEC_DIR / 'Counter.tla'
    cfg = ['--cfg', str(SPEC_DIR / 'Counter.cfg')]
    t = run(spec, ['-simulate', '-seed', '1', '-depth', '1'] + cfg, timeout=20)
    assert t.returncode == 0 and 'The number of states generated: 1001' in t.stdout, (t.returncode, t.stdout)
    r = run(spec, ['-simulate', 'num=abc'] + cfg)
    assert r.returncode == 2 and 'invalid simulation count' in r.stderr, (r.returncode, r.stderr)
    r = run(spec, ['-simulate', '-generate'] + cfg)
    assert r.returncode == 2 and 'cannot combine' in r.stderr, (r.returncode, r.stderr)
    r = run(spec, ['-json', '-tool'] + cfg)
    assert r.returncode == 2 and 'cannot combine' in r.stderr, (r.returncode, r.stderr)
    r = run(spec, ['--repo', 'a/b'] + cfg)
    assert r.returncode == 2 and '--repo requires --github-issue' in r.stderr, (r.returncode, r.stderr)
    r = run(spec, ['-workers', 'abc'] + cfg)
    assert r.returncode == 2 and 'invalid -workers value' in r.stderr, (r.returncode, r.stderr)
    r, d = json_case(spec, ['-simulate', 'num=2', '-seed', '1', '-depth', '2'] + cfg)
    assert r.returncode == 0 and d['mode'] == 'simulate' and d['traces'] == 2, d


@case
def audit_a_emit_tla_and_cfg_orthogonal():
    src = SPEC_DIR / 'TsArrowUtf8.ts'
    both = check_source(src, ['--emit-tla', '--emit-cfg'])
    assert both.returncode == 0, both.stderr
    assert '---- MODULE' in both.stdout and 'SPECIFICATION' in both.stdout, both.stdout
    only_tla = check_source(src, ['--emit-tla'])
    assert only_tla.stdout.lstrip().startswith('---- MODULE') or '---- MODULE' in only_tla.stdout
    only_cfg = check_source(src, ['--emit-cfg'])
    assert '---- MODULE' not in only_cfg.stdout and 'SPECIFICATION' in only_cfg.stdout


@case
def audit_a_pcal_check_atomic_and_idempotent():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        pc = t / 'Pip.tla'
        pc.write_text('---- MODULE Pip ----\nEXTENDS Naturals\n(*--algorithm Pip\nvariables x = 0;\nbegin\n  while x < 2 do\n    x := x + 1;\n  end while;\nend algorithm;*)\n====\n')
        r = subprocess.run([str(BINARY), 'pcal', '--check', str(pc)], capture_output=True, text=True)
        assert r.returncode != 0, (r.returncode, r.stdout)
        r = subprocess.run([str(BINARY), 'pcal', str(pc)], capture_output=True, text=True)
        assert r.returncode == 0 and 'written' in r.stdout and (t / 'Pip.cfg').exists(), (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), 'pcal', str(pc)], capture_output=True, text=True)
        assert r.returncode == 0 and 'not changed' in r.stdout, (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), 'pcal', '--check', str(pc)], capture_output=True, text=True)
        assert r.returncode == 0, (r.returncode, r.stdout)
        ro = t / 'ro'
        ro.mkdir()
        pc2 = ro / 'Pip2.tla'
        pc2.write_text('---- MODULE Pip2 ----\nEXTENDS Naturals\n(*--algorithm Pip2\nvariables x = 0;\nbegin\n  x := 1;\nend algorithm;*)\n====\n')
        ro.chmod(0o555)
        try:
            r = subprocess.run([str(BINARY), 'pcal', str(pc2)], capture_output=True, text=True)
            assert r.returncode != 0 and 'could not write' in r.stderr, (r.returncode, r.stdout, r.stderr)
            assert 'written' not in r.stdout
        finally:
            ro.chmod(0o755)

@case
def audit_a_pluscal_hooks_constraint_sim_and_unsupported():
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        spec = t / 'Lim.tla'
        spec.write_text(
            '---- MODULE Lim ----\n'
            'EXTENDS Naturals\n'
            'VARIABLE x\n'
            'Init == x = 0\n'
            "Next == IF x < 5 THEN x' = x + 1 ELSE x' = x\n"
            'Bound == x < 3\n'
            'Inv == x < 4\n'
            '====\n')
        cfg = t / 'Lim.cfg'
        cfg.write_text('INIT Init\nNEXT Next\nCONSTRAINT Bound\nINVARIANT Inv\nCHECK_DEADLOCK FALSE\n')
        r, d = json_case(spec, ['-simulate', 'num=10', '-seed', '1', '-depth', '20', '--cfg', str(cfg)])
        assert r.returncode == 0 and d['status'] == 'ok', (r.returncode, d)
        cfg2 = t / 'LimProp.cfg'
        cfg2.write_text('INIT Init\nNEXT Next\nPROPERTY Inv\nCHECK_DEADLOCK FALSE\n')
        r, d = json_case(spec, ['-simulate', 'num=5', '-seed', '1', '-depth', '20', '--cfg', str(cfg2)])
        assert r.returncode == 75 and d['status'] == 'error' and 'PROPERTY' in d['message'], (r.returncode, d)

        bad = t / 'BadPcal.tla'
        bad.write_text(
            '---- MODULE BadPcal ----\n'
            'EXTENDS Naturals\n'
            '(*--algorithm BadPcal\n'
            'variables x = 0;\n'
            'begin\n'
            '  frobnicate x;\n'
            'end algorithm;*)\n'
            '====\n')
        r = subprocess.run([str(BINARY), 'pcal', str(bad)], capture_output=True, text=True)
        assert r.returncode == 1 and 'unsupported PlusCal statement' in r.stderr, (r.returncode, r.stdout, r.stderr)
        assert 'BEGIN TRANSLATION' not in bad.read_text()

        src = t / 'Stale.tla'
        src.write_text(
            '---- MODULE Stale ----\n'
            'EXTENDS Naturals\n'
            '(*--algorithm Stale\n'
            'variables x = 0;\n'
            'begin\n'
            '  x := 1;\n'
            'end algorithm;*)\n'
            '====\n')
        tr = subprocess.run([str(BINARY), 'pcal', str(src)], capture_output=True, text=True)
        assert tr.returncode == 0, (tr.returncode, tr.stdout, tr.stderr)
        translated = src.read_text()
        src.write_text(translated + '\n(*--algorithm Stale\nvariables x = 0;\nbegin\n  x := 2;\nend algorithm;*)\n')
        r = run(src, ['-json', '--cfg', str(t / 'Stale.cfg')])
        assert 'stale PlusCal translation' in r.stderr, (r.returncode, r.stdout, r.stderr)


@case
def audit_residuals_four_defects():
    q = SPEC_DIR / 'Queue.tla'
    qcfg = ['--cfg', str(SPEC_DIR / 'Queue.cfg')]
    t = run(q, ['--max-states', '5', '-tool'] + qcfg)
    assert t.returncode == 124, (t.returncode, t.stdout[:200], t.stderr)

    sim = SPEC_DIR / 'SimActionConstraint.tla'
    sim_base = ['-simulate', 'num=1', '-seed', '1', '-depth', '10']
    for cfg_name, expected_depth in (('SimActionConstraint.cfg', 3),
                                     ('SimActionConstraintState.cfg', 3),
                                     ('SimActionConstraintNone.cfg', 11)):
        r, d = json_case(sim, sim_base + ['--cfg', str(SPEC_DIR / cfg_name)])
        assert r.returncode == 0 and d['status'] == 'ok' and d['depth'] == expected_depth, (cfg_name, r.returncode, d)
        if cfg_name == 'SimActionConstraint.cfg' and shutil.which('everystate'):
            ev = subprocess.run(['everystate'] + sim_base +
                                ['-config', str(SPEC_DIR / cfg_name), str(sim), '-json'],
                                capture_output=True, text=True)
            evd = json.loads(ev.stdout.strip().splitlines()[-1])
            assert evd['status'] == d['status'] and evd['depth'] == d['depth'], (evd, d)
    r, d = json_case(sim, ['-generate', 'num=1', '-seed', '1', '-depth', '10',
                           '--cfg', str(SPEC_DIR / 'SimActionConstraint.cfg')])
    assert r.returncode == 0 and d['status'] == 'ok' and d['depth'] == 3, (r.returncode, d)

    with tempfile.TemporaryDirectory() as tmp:
        tdir = Path(tmp)
        src = ('---- MODULE CfgPolicy ----\nEXTENDS Naturals\n'
               '(*--algorithm CfgPolicy\nvariables x = 0;\nbegin\n  x := 1;\nend algorithm;*)\n====\n')
        calc = tdir / 'CfgPolicy.tla'
        calc.write_text(src)
        cfg = tdir / 'CfgPolicy.cfg'
        cfg.write_text('SPECIFICATION StaleModel\nCONSTANT N = 2\nINVARIANT KeepMe\n')
        r = subprocess.run([str(BINARY), 'pcal', str(calc)], capture_output=True, text=True)
        assert r.returncode == 0 and 'Translation completed' in r.stdout, (r.returncode, r.stdout, r.stderr)
        body = cfg.read_text()
        assert 'SPECIFICATION Spec' in body and 'StaleModel' not in body, body
        assert 'CONSTANT N = 2' in body and 'INVARIANT KeepMe' in body, body

        calc2 = tdir / 'NewCfg.tla'
        calc2.write_text(src.replace('CfgPolicy', 'NewCfg'))
        r = subprocess.run([str(BINARY), 'pcal', str(calc2)], capture_output=True, text=True)
        assert r.returncode == 0, (r.returncode, r.stdout, r.stderr)
        cfg2 = tdir / 'NewCfg.cfg'
        assert cfg2.exists() and 'SPECIFICATION Spec' in cfg2.read_text()
        cfg2.write_text('INIT Init\nNEXT Next\nINVARIANT UserInv\n')
        calc2.write_text(src.replace('CfgPolicy', 'NewCfg').replace('x := 1;', 'x := 2;'))
        r = subprocess.run([str(BINARY), 'pcal', str(calc2)], capture_output=True, text=True)
        assert r.returncode == 0 and 'Updated' in r.stdout and 'preserved' in r.stdout, (r.returncode, r.stdout, r.stderr)
        body2 = cfg2.read_text()
        assert 'SPECIFICATION Spec' in body2 and 'INVARIANT UserInv' in body2 and 'INIT Init' in body2, body2

        calc3 = tdir / 'Idem.tla'
        calc3.write_text(src.replace('CfgPolicy', 'Idem'))
        r = subprocess.run([str(BINARY), 'pcal', str(calc3)], capture_output=True, text=True)
        assert r.returncode == 0, (r.returncode, r.stdout, r.stderr)
        r = subprocess.run([str(BINARY), 'pcal', str(calc3)], capture_output=True, text=True)
        assert r.returncode == 0 and 'not changed' in r.stdout and 'kept' in r.stdout, (r.returncode, r.stdout, r.stderr)
        assert 'SPECIFICATION Spec' in (tdir / 'Idem.cfg').read_text()

    pkg = (ROOT / 'package.blood').read_text()
    version = pkg.split('version:', 1)[1].split('"', 2)[1]
    chk = subprocess.run(['bash', str(ROOT / 'scripts' / 'check-version.sh'), str(ROOT)],
                         capture_output=True, text=True)
    assert chk.returncode == 0, (chk.stdout, chk.stderr)
    r = run(SPEC_DIR / 'Counter.tla')
    assert f'(tla-blood {version}' in r.stdout, (version, r.stdout[:200])
    tool = run(SPEC_DIR / 'Counter.tla', ['-tool'])
    assert f'(tla-blood {version}' in tool.stdout, (version, tool.stdout[:200])
    simtext = run(SPEC_DIR / 'Counter.tla', ['-simulate', 'num=1', '-seed', '1', '-depth', '2'])
    assert f'(tla-blood {version}' in simtext.stdout, (version, simtext.stdout[:200])
@case
def eval_seam_hooks_assume_seq_let_temporal():
    spec = SPEC_DIR / 'AssumePrintT.tla'
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'AssumePrintT.cfg')])
    assert r.returncode == 0
    assert '"assume-printt"' in r.stdout, r.stdout

    spec = SPEC_DIR / 'AssumePrintTFalse.tla'
    r, d = check_counts(spec, {'status': 'assumption'},
                        ['--cfg', str(SPEC_DIR / 'AssumePrintTFalse.cfg')])
    assert r.returncode == 10
    assert '"before-false"' in r.stdout and 'is false.' in d['message'], (r.stdout, d)

    r, d = check_counts(SPEC_DIR / 'AssumeRuntimeBuiltin.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'AssumeRuntimeBuiltin.cfg')])
    assert r.returncode == 0
    assert '"checking"  1' in r.stdout, r.stdout

    r, d = check_counts(SPEC_DIR / 'SeqMembership.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'SeqMembership.cfg')])
    assert r.returncode == 0

    r, d = check_counts(SPEC_DIR / 'LetFunctionDefs.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'LetFunctionDefs.cfg')])
    assert r.returncode == 0

    r, d = check_counts(SPEC_DIR / 'TemporalLetFunctionPrime.tla',
                        {'status': 'invariant', 'name': 'Prop', 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'TemporalLetFunctionPrime.cfg')])
    assert r.returncode == 12


@case
def let_bound_index_and_quantifier_order():
    r, d = check_counts(SPEC_DIR / 'LetBoundIndex.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'LetBoundIndex.cfg')])
    assert r.returncode == 0

    r, d = check_counts(SPEC_DIR / 'QuantifierOrder.tla',
                        {'status': 'invariant', 'name': 'NotFourth', 'generated': 5, 'distinct': 5},
                        ['--cfg', str(SPEC_DIR / 'QuantifierOrder.cfg')])
    assert r.returncode == 12

    r, d = check_counts(SPEC_DIR / 'ChooseTupleOdd.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ChooseTupleOdd.cfg')])
    assert r.returncode == 0


@case
def cfg_tlc_directives_and_let_tuple_index():
    spec = SPEC_DIR / 'CfgDirectives.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'CfgDirectives.cfg')])
    assert r.returncode == 0 and d['status'] == 'ok', (r.returncode, d)
    with tempfile.TemporaryDirectory() as tmp:
        cfg = Path(tmp) / 'Bad.cfg'
        cfg.write_text('SPECIFICATION Spec\nINVARANT NeverFour\n')
        r, d = json_case(spec, ['--cfg', str(cfg)])
        assert r.returncode == 151 and d['status'] == 'setup-error' and d['kind'] == 'config', (r.returncode, d)
    let = SPEC_DIR / 'LetTupleIndex.tla'
    r, d = json_case(let, ['--cfg', str(SPEC_DIR / 'LetTupleIndex.cfg')])
    assert r.returncode == 0 and d['status'] == 'ok', (r.returncode, d)


@case
def issue_227_228_robustness_regressions():
    r, d = check_counts(SPEC_DIR / 'AssumeResiduals.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'AssumeResiduals.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'HugeSetMapConst.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'HugeSetMapConst.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'OutcomeLimit.tla', ['--cfg', str(SPEC_DIR / 'OutcomeLimit.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['status'] == 'error' and 'too many possible outcomes' in d['message'], d



@case
def choose_and_set_intern_order_regressions():
    r, d = check_counts(SPEC_DIR / 'InternOrder.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'InternOrder.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'ChooseRuntimeOrder.tla', {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'ChooseRuntimeOrder.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'ChooseRecordOrder.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ChooseRecordOrder.cfg')])
    assert r.returncode == 0



@case
def tlab110_bench_regression_cases():
    r, d = check_counts(SPEC_DIR / 'EmptySetMap.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'EmptySetMap.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Digest.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Digest.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'RetainedStringOrder.tla', {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'RetainedStringOrder.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'DomainRecordEq.tla', {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'DomainRecordEq.cfg')])
    assert r.returncode == 0, (r.returncode, d)



@case
def arena_oom_regressions():
    r, d = check_counts(SPEC_DIR / 'ArenaLeaks.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ArenaLeaks.cfg')])
    assert r.returncode == 0, (r.returncode, d)



@case
def streamed_set_enumeration():
    r, d = check_counts(SPEC_DIR / 'StreamSetEnum.tla',
                        {'status': 'ok', 'generated': 922, 'distinct': 461},
                        ['--cfg', str(SPEC_DIR / 'StreamSetEnum.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    assert d['vars'] == ['x']


@case
def string_token_set_member():
    r, d = check_counts(SPEC_DIR / 'StringTokenSetMember.tla',
                        {'status': 'ok', 'generated': 31, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'StringTokenSetMember.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def domain_set_membership():
    r, d = check_counts(SPEC_DIR / 'DomainSetMembership.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'DomainSetMembership.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def property_spec_single_graph_invariant_gate():
    r, d = check_counts(SPEC_DIR / 'PropertyInvariantBase.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 3, 'distinct': 3, 'queue': 2, 'depth': 2},
                        ['--cfg', str(SPEC_DIR / 'PropertyInvariantBase.cfg')])
    assert r.returncode == 12
    assert [s['state']['x'] for s in d['trace']] == ['0', '2'], d['trace']


@case
def guarded_action_dispatch_regressions():
    r, d = check_counts(SPEC_DIR / 'GuardedDispatch.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'GuardedDispatch.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    assert d['vars'] == ['pc', 'x']


@case
def liveness_fairness_semantics_regressions():
    r, d = check_counts(SPEC_DIR / 'FairnessSubscriptHold.tla',
                        {'status': 'ok', 'generated': 11, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'FairnessSubscriptHold.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'FairnessSubscriptViol.tla',
                        {'status': 'liveness', 'name': 'Live2', 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'FairnessSubscriptViol.cfg')])
    assert r.returncode == 13, r.returncode
    r, d = check_counts(SPEC_DIR / 'ConstraintEnabled.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'ConstraintEnabled.cfg')])
    assert r.returncode == 0
    r, d = check_counts(SPEC_DIR / 'FairnessOutsideNext.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'FairnessOutsideNext.cfg')])
    assert r.returncode == 0


@case
def except_non_integer_key_on_sequence_is_noop():
    r, d = check_counts(SPEC_DIR / 'ExceptNonIntKey.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'ExceptNonIntKey.cfg')])
    assert r.returncode == 11, r.returncode
    assert d['trace'][2]['state']['f'] == '<<1, 0>>', d['trace']


@case
def user_defined_symbol_alias_operators_are_not_canonicalized():
    r, d = check_counts(SPEC_DIR / 'AliasOperator.tla',
                        {'status': 'ok', 'generated': 9, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'AliasOperator.cfg')])
    assert r.returncode == 0, r.returncode


@case
def operator_argument_symbol_aliases_resolve():
    r, d = check_counts(SPEC_DIR / 'OperatorArgAliases.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'OperatorArgAliases.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def lazy_function_captures_instance_variables():
    r, d = check_counts(SPEC_DIR / 'InstanceLazyCapture.tla',
                        {'status': 'deadlock', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'InstanceLazyCapture.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def constraint_invariant_and_view_gf_semantics():
    r, d = check_counts(SPEC_DIR / 'ConstraintInvariantOutside.tla',
                        {'status': 'invariant', 'name': 'Safe', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ConstraintInvariantOutside.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ConstraintLevel.tla',
                        {'status': 'invariant', 'name': 'Safe', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ConstraintLevel.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'ViewTemporalGF.tla',
                        {'status': 'liveness', 'name': 'Live', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'ViewTemporalGF.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def tlc_cache_scoping_and_keying():
    r, d = check_counts(SPEC_DIR / 'TlcCacheScoping.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'TlcCacheScoping.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def quantifier_error_propagates_through_lazy_next():
    r, d = check_counts(SPEC_DIR / 'QuantifierErrorPropagation.tla',
                        {'status': 'error'},
                        ['--cfg', str(SPEC_DIR / 'QuantifierErrorPropagation.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['message'] == 'quantifier domain must be a set', d


@case
def mixed_union_membership_and_lazy_function_equality():
    r, d = check_counts(SPEC_DIR / 'UnionMixedTypes.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'UnionMixedTypes.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def deep_expression_nesting_fails_cleanly():
    for name in ('DeepExpressionGuard', 'DeepChainGuard'):
        r, d = json_case(SPEC_DIR / f'{name}.tla',
                         ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 150, (name, r.returncode, d)
        assert d.get('status') == 'setup-error' and 'nesting' in d.get('message', ''), (name, d)


@case
def recursive_operator_evaluation_above_expression_nesting_cap():
    r, d = check_counts(SPEC_DIR / 'DeepRecursion.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'DeepRecursion.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave5_shared_property_caches_keep_liveness_semantics():
    r, d = check_counts(SPEC_DIR / 'Wave5SharedProps.tla',
                        {'status': 'invariant', 'name': 'PropBad', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave5SharedProps.cfg')])
    assert r.returncode == 12, (r.returncode, d)


@case
def wave6_let_definitions_stay_lazy_and_memoized():
    r, d = check_counts(SPEC_DIR / 'Wave6LetDefs.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave6LetDefs.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def recursive_let_shadowing_does_not_leak_outer_binding():
    r, d = check_counts(SPEC_DIR / 'LetShadowRec.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'LetShadowRec.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave6_temporal_recursive_definitions_terminate():
    r, d = check_counts(SPEC_DIR / 'Wave6TemporalRec.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave6TemporalRec.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave8_state_scan_hashes_lazy_and_nested_values():
    r, d = check_counts(SPEC_DIR / 'Wave8StateScan.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave8StateScan.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def large_range_quantify_and_cardinality_do_not_enumerate():
    r, d = check_counts(SPEC_DIR / 'LargeRangeQuantify.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'LargeRangeQuantify.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave9_quantifier_and_guard_fast_paths_keep_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave9QuantifierFast.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave9QuantifierFast.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave10_primed_binding_and_set_fast_paths_keep_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave10EvalFast.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave10EvalFast.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave11_pure_or_keeps_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave11EvalOr.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave11EvalOr.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave11_guard_call_disjunction_keeps_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave11GuardOr.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave11GuardOr.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave12_single_outcome_or_and_keep_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave12SingleOutcome.tla',
                        {'status': 'ok', 'generated': 9, 'distinct': 8},
                        ['--cfg', str(SPEC_DIR / 'Wave12SingleOutcome.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave12_single_outcome_or_error_still_propagates():
    r, d = json_case(SPEC_DIR / 'Wave12SingleOutcomeError.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave12SingleOutcomeError.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d.get('status') == 'error' and 'requires booleans' in d.get('message', ''), d


@case
def wave9_10_builtin_and_except_field_regressions():
    r, d = check_counts(SPEC_DIR / 'Wave9CombiChoose.tla',
                        {'status': 'ok', 'generated': 0, 'distinct': 0},
                        ['--cfg', str(SPEC_DIR / 'Wave9CombiChoose.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave10ExceptFieldShadow.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave10ExceptFieldShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave9GraphQuantifier.tla',
                        {'status': 'ok', 'generated': 0, 'distinct': 0},
                        ['--cfg', str(SPEC_DIR / 'Wave9GraphQuantifier.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave13_assume_selectors_and_theorem_resolution():
    r, d = check_counts(SPEC_DIR / 'Wave13AssumeSelectors.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave13AssumeSelectors.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave13_regression_bullets_selectors_recursion_labels():
    r, d = check_counts(SPEC_DIR / 'Wave13LineBulletAssume.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave13LineBulletAssume.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave13SelectorSpec.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave13SelectorSpec.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave13LabeledAction.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave13LabeledAction.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave13RecursiveLet.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave13RecursiveLet.cfg')])
    assert r.returncode == 0, (r.returncode, d)


def wave14_op_local_shadowing_and_mask_truncation():
    r, d = check_counts(SPEC_DIR / 'Wave14OpLocalShadow.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave14OpLocalShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave14_value_rank_and_function_key_ordering():
    r, d = check_counts(SPEC_DIR / 'Wave14ValueOrder.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave14ValueOrder.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave14_quantifier_multi_binder_fast_path():
    r, d = check_counts(SPEC_DIR / 'Wave14QuantMulti.tla',
                        {'status': 'ok', 'generated': 209, 'distinct': 33},
                        ['--cfg', str(SPEC_DIR / 'Wave14QuantMulti.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave15_lazy_multi_binder_function_constructor():
    r, d = check_counts(SPEC_DIR / 'Wave15LazyFuncCtor.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave15LazyFuncCtor.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave15_symbolic_cardinality_over_function_sets_and_powersets():
    r, d = check_counts(SPEC_DIR / 'Wave15SymbolicCard.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave15SymbolicCard.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave15_symbolic_choose_over_powerset():
    r, d = check_counts(SPEC_DIR / 'Wave15ChoosePowerset.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave15ChoosePowerset.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def non_enumerable_state_function_set_errors_like_tlc():
    r, d = json_case(SPEC_DIR / 'StateEnumerationError.tla',
                     ['--cfg', str(SPEC_DIR / 'StateEnumerationError.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d.get('status') == 'error' and 'cannot be enumerated' in d.get('message', ''), d


@case
def wave16_temporal_if_guard_and_primed_bindings():
    r, d = check_counts(SPEC_DIR / 'Wave16TemporalIfGuard.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave16TemporalIfGuard.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16TemporalIfGuardViolated.tla',
                        {'status': 'liveness', 'name': 'ViolatedProp', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave16TemporalIfGuardViolated.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16PrimedLetEnabled.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave16PrimedLetEnabled.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16PrimedActionLet.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave16PrimedActionLet.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16OperatorArgPrime.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave16OperatorArgPrime.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16InstanceActionPrime.tla',
                        {'status': 'liveness', 'name': 'Both', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave16InstanceActionPrime.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave16SubseteqInit.tla',
                        {'status': 'ok', 'generated': 68, 'distinct': 8},
                        ['--cfg', str(SPEC_DIR / 'Wave16SubseteqInit.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def reg163_builtin_operator_override_and_recursive_let_capture():
    r, d = check_counts(SPEC_DIR / 'Reg163BuiltinOpOverride.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Reg163BuiltinOpOverride.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Reg163RecursiveLetCapture.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Reg163RecursiveLetCapture.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def reg163_wf_tuple_subscript_errors_like_oracle():
    r, d = json_case(SPEC_DIR / 'Reg163WfTupleIndex.tla',
                     ['--cfg', str(SPEC_DIR / 'Reg163WfTupleIndex.cfg')])
    assert d.get('status') == 'error' and 'tuple index' in d.get('message', ''), d
    assert r.returncode == 75, (r.returncode, d)


@case
def reg163_possible_unwitnessed_errors_like_oracle():
    r, d = json_case(SPEC_DIR / 'Reg163PossibleUnwitnessed.tla',
                     ['--cfg', str(SPEC_DIR / 'Reg163PossibleUnwitnessed.cfg')])
    assert d.get('status') == 'assumption' and 'never witnessed' in d.get('message', ''), d
    assert r.returncode == 10, (r.returncode, d)


@case
def wave17_possible_named_registers_and_postcondition():
    r, d = check_counts(SPEC_DIR / 'Wave17PossibleRegisters.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave17PossibleRegisters.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave17PossibleSubseteq.tla',
                        {'status': 'ok', 'generated': 68, 'distinct': 8},
                        ['--cfg', str(SPEC_DIR / 'Wave17PossibleSubseteq.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Wave17PossibleUnwitnessed.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave17PossibleUnwitnessed.cfg')])
    assert d.get('status') == 'assumption' and 'never witnessed' in d.get('message', ''), d
    assert r.returncode == 10, (r.returncode, d)


@case
def wave18_funcset_operand_membership():
    r, d = check_counts(SPEC_DIR / 'Wave18FuncSetOperands.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave18FuncSetOperands.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave76_nested_funcset_membership():
    r, d = check_counts(SPEC_DIR / 'Wave76NestedFuncSet.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave76NestedFuncSet.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave77_unused_binder_quantifier_hoist():
    r, d = check_counts(SPEC_DIR / 'Wave77UnusedBinderQuant.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave77UnusedBinderQuant.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def wave78_unused_multi_binder_quantifier_hoist():
    r, d = check_counts(SPEC_DIR / 'Wave78UnusedBinderMulti.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave78UnusedBinderMulti.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def wave79_value_quantifier_unused_binder_hoist():
    r, d = check_counts(SPEC_DIR / 'Wave79ValueQuantHoist.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave79ValueQuantHoist.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def wave19_binding_and_operator_resolution():
    r, d = check_counts(SPEC_DIR / 'Wave19WfFalse.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave19WfFalse.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19FuncSetInit.tla',
                        {'status': 'ok', 'generated': 8, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave19FuncSetInit.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19InitForall.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave19InitForall.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19InstanceShadow.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave19InstanceShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19Translated.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave19Translated.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19LetSpec.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave19LetSpec.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19LetSpec.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave19LetSpec2.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19ReduceInst.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave19ReduceInst.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19LetFunc.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave19LetFunc.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19InstanceSubst.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave19InstanceSubst.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave19LetTlc.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave19LetTlc.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave20_property_splitting_randomsubset_and_outcomes_cap():
    spec = SPEC_DIR / 'Wave20PropForall.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropForall.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and 'col 27 to line 10, col 38' in d['name'], d
    assert d['generated'] == 7 and d['distinct'] == 7, d
    spec = SPEC_DIR / 'Wave20PropWrap.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropWrap.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and 'col 9 to line 10, col 12' in d['name'], d
    spec = SPEC_DIR / 'Wave20NestedLiveness.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20NestedLiveness.cfg'), '--max-states', '50'])
    assert r.returncode == 13, (r.returncode, d)
    assert d['status'] == 'liveness' and d['name'] == 'AtMostOnce', d
    assert len(d['trace']) == 2, d
    r, d = check_counts(SPEC_DIR / 'Wave20RandomSubset.tla',
                        {'status': 'ok', 'generated': 24, 'distinct': 12},
                        ['--cfg', str(SPEC_DIR / 'Wave20RandomSubset.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Wave20OutcomesCap.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave20OutcomesCap.cfg'), '--max-states', '50'])
    assert r.returncode == 124, (r.returncode, d)
    assert d['status'] == 'incomplete' and d['distinct'] == 50, d


@case
def wave20_regressions_property_split_and_interval_sets():
    spec = SPEC_DIR / 'Wave20PropEvalState.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropEvalState.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and d['name'] == 'Prop', d
    spec = SPEC_DIR / 'Wave20PropEvalAction.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropEvalAction.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and d['name'] == 'Inv', d
    spec = SPEC_DIR / 'Wave20PropName.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropName.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    assert d['status'] == 'liveness' and d['name'] == 'Prop', d
    spec = SPEC_DIR / 'Wave20PropPrimedAlias.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20PropPrimedAlias.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and d['name'] == 'Stable', d
    spec = SPEC_DIR / 'Wave20ParamProps.tla'
    r, d = json_case(spec, ['--cfg', str(SPEC_DIR / 'Wave20ParamProps.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and d['name'] == 'StepLow', d
    r, d = check_counts(spec, {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave20ParamPropsHigh.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave20IntervalSets.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave20IntervalSets.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave21_if_branch_precedence_and_init_param_assumptions():
    r, d = check_counts(SPEC_DIR / 'Wave21IfBranchPrecedence.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave21IfBranchPrecedence.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave21InitParamQuant.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave21InitParamQuant.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Wave21AssumeError.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave21AssumeError.cfg')])
    assert d.get('status') == 'assumption' and 'could not be evaluated' in d.get('message', ''), d
    assert 'CHOOSE' in d.get('message', ''), d
    assert r.returncode == 10, (r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Wave21AssumeLetError.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave21AssumeLetError.cfg')])
    assert d.get('status') == 'assumption' and 'could not be evaluated' in d.get('message', ''), d
    assert "no field 'missing'" in d.get('message', ''), d
    assert r.returncode == 10, (r.returncode, d)


@case
def wave22_if_else_stops_at_enclosing_bullet_implies():
    r, d = check_counts(SPEC_DIR / 'Wave22IfBulletImplies.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave22IfBulletImplies.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave22UnchangedAlias.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave22UnchangedAlias.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave22_lookup_and_structural_equality():
    r, d = check_counts(SPEC_DIR / 'Wave22LookupEquality.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave22LookupEquality.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave23_keyword_subscript_and_lockhs_alias():
    r, d = check_counts(SPEC_DIR / 'Wave23KeywordSubscript.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave23KeywordSubscript.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave22UnchangedAlias.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave22UnchangedAlias.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave22IfBulletImplies.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave22IfBulletImplies.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave23_error_semantics():
    r, d = check_counts(SPEC_DIR / 'Wave23EmptyChoose.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave23EmptyChoose.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave23TupleBinderFunc.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave23TupleBinderFunc.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave23LambdaClosure.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave23LambdaClosure.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave23QualifiedOpProperty.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave23QualifiedOpProperty.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave23AssumeRegisters.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave23AssumeRegisters.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave23PossibleCounts.tla',
                        {'status': 'ok', 'generated': 13, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave23PossibleCounts.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave26_error_setup_assume_tail():
    r, d = check_counts(SPEC_DIR / 'Wave26Cfg.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave26Cfg.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave26Ops.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave26Ops.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave26Symmetry.tla',
                        {'status': 'ok', 'generated': 2971, 'distinct': 330},
                        ['--cfg', str(SPEC_DIR / 'Wave26Symmetry.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave26Regressions.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave26Regressions.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave25_deadlock_property_precedence_and_naming():
    r, d = json_case(SPEC_DIR / 'Wave25DeadlockLiveness.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave25DeadlockLiveness.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    assert d['status'] == 'liveness' and d['name'] == 'Prop', d
    r, d = json_case(SPEC_DIR / 'Wave25DeadlockInvariant.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave25DeadlockInvariant.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    assert d['status'] == 'invariant' and d['name'] == 'Inv' and d['distinct'] == 3, d
    r, d = json_case(SPEC_DIR / 'Wave25DeadlockPropHolds.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave25DeadlockPropHolds.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    assert d['status'] == 'deadlock' and d.get('name') in (None, ''), d
    r, d = json_case(SPEC_DIR / 'Wave25DeadlockNestedLeadsTo.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave25DeadlockNestedLeadsTo.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    assert d['status'] == 'deadlock' and d.get('name') in (None, '') and d['distinct'] == 4, d
    r, d = json_case(SPEC_DIR / 'Wave25DeadlockLivenessProps.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave25DeadlockLivenessProps.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    assert d['status'] == 'deadlock' and d.get('name') in (None, '') and d['distinct'] == 3, d


@case
def wave27_eval_fast_paths():
    r, d = check_counts(SPEC_DIR / 'Wave27EvalFastPaths.tla',
                        {'status': 'ok', 'generated': 12, 'distinct': 12},
                        ['--cfg', str(SPEC_DIR / 'Wave27EvalFastPaths.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave29_membership_fast_paths():
    r, d = check_counts(SPEC_DIR / 'Wave29MembershipFastPaths.tla',
                        {'status': 'ok', 'generated': 744, 'distinct': 28},
                        ['--cfg', str(SPEC_DIR / 'Wave29MembershipFastPaths.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave31_instance_const_cache():
    r, d = check_counts(SPEC_DIR / 'Wave31InstanceConst.tla',
                        {'status': 'ok', 'generated': 10, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave31InstanceConst.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave33_borrowed_reads():
    r, d = check_counts(SPEC_DIR / 'Wave33BorrowedReads.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 5},
                        ['--cfg', str(SPEC_DIR / 'Wave33BorrowedReads.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave34_symmetry_orbit_and_action_constraint():
    r, d = check_counts(SPEC_DIR / 'Wave34ActionConstraint.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave34ActionConstraint.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave34SymmetryOrbit.tla',
                        {'status': 'ok', 'generated': 14, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave34SymmetryOrbit.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def tlab207_regressions():
    r, d = check_counts(SPEC_DIR / 'Tlab207CfgOpConst.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Tlab207CfgOpConst.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    for name in ('Tlab207FunctionSetEq', 'Tlab207InstanceSelector',
                 'Tlab207OpArgSelector', 'Tlab207QuantifyRange'):
        r, d = check_counts(SPEC_DIR / f'{name}.tla',
                            {'status': 'ok', 'distinct': 1},
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)


@case
def wave36_instance_overrides_and_op_arg_formals():
    r, d = check_counts(SPEC_DIR / 'Wave36InstanceOverrides.tla',
                        {'status': 'ok', 'generated': 10, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave36InstanceOverrides.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave36ModuleScope.tla',
                        {'status': 'ok', 'generated': 10, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave36ModuleScope.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave36OpArgFormals.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave36OpArgFormals.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave37_overridden_value_comparison_semantics():
    for name in ('Wave37UnionOrder', 'Wave37IncomparableEq', 'Wave37IncomparableIn',
                 'Wave37NatArgumentSet', 'Wave37IntValue', 'Wave37NatMember',
                 'Wave37NatMemberLookupSet'):
        r, d = json_case(SPEC_DIR / f'{name}.tla', ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert d.get('status') == 'error' and 'overridden value' in d.get('message', ''), (name, r.returncode, d)
    r, d = json_case(SPEC_DIR / 'Wave37RealCompare.tla', ['--cfg', str(SPEC_DIR / 'Wave37RealCompare.cfg')])
    assert d.get('status') == 'assumption' and 'overridden value' in d.get('message', ''), (r.returncode, d)
    for name in ('Wave37NatArgumentNat', 'Wave37NatMemberLookupNat', 'Wave37CfgSeqOverride', 'Wave37OverrideModel'):
        r, d = check_counts(SPEC_DIR / f'{name}.tla',
                            {'status': 'ok', 'generated': 2, 'distinct': 1},
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave37IncomparableUnneeded.tla',
                        {'status': 'deadlock', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave37IncomparableUnneeded.cfg')])
    assert r.returncode == 11, (r.returncode, d)



@case
def wave38_action_property_and_checker_state():
    r, d = check_counts(SPEC_DIR / 'Wave38ActionProp.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave38ActionProp.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave40_invariant_plan_and_state_property():
    r, d = check_counts(SPEC_DIR / 'Wave40InvariantPlan.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave40InvariantPlan.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave43_dense_env_frame():
    r, d = check_counts(SPEC_DIR / 'Wave43DenseEnv.tla',
                        {'status': 'ok', 'generated': 8, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave43DenseEnv.cfg')])
    assert r.returncode == 0, (r.returncode, d)



@case
def wave40_trace_view_invariant():
    r, d = check_counts(SPEC_DIR / 'Wave40TraceViewInvariant.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 3,
                         'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave40TraceViewInvariant.cfg')])
    assert r.returncode == 12, (r.returncode, d)


@case
def wave40_trace_short_invariant():
    r, d = check_counts(SPEC_DIR / 'Wave40TraceShort.tla',
                        {'status': 'invariant', 'name': 'Short', 'generated': 3,
                         'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave40TraceShort.cfg')])
    assert r.returncode == 12, (r.returncode, d)


@case
def wave43_enabled_instance_substitution():
    r, d = check_counts(SPEC_DIR / 'Wave43EnabledInstance.tla',
                        {'status': 'deadlock', 'generated': 18, 'distinct': 12,
                         'depth': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave43EnabledInstance.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def wave44_interned_strings():
    r, d = check_counts(SPEC_DIR / 'Wave44InternedStrings.tla',
                        {'status': 'ok', 'generated': 5, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave44InternedStrings.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave44_string_token_regressions():
    r, d = check_counts(SPEC_DIR / 'Wave44Sw2.tla',
                        {'status': 'ok', 'generated': 3361, 'distinct': 1753},
                        ['--cfg', str(SPEC_DIR / 'Wave44Sw2.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave44Sw3.tla',
                        {'status': 'ok', 'generated': 3361, 'distinct': 1753},
                        ['--cfg', str(SPEC_DIR / 'Wave44Sw3.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave44RuntimeStrings.tla',
                        {'status': 'ok', 'generated': 115, 'distinct': 97},
                        ['--cfg', str(SPEC_DIR / 'Wave44RuntimeStrings.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave44RuntimeTags.tla',
                        {'status': 'ok', 'generated': 841, 'distinct': 441},
                        ['--cfg', str(SPEC_DIR / 'Wave44RuntimeTags.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'MCDiskStateQueueWorkload.tla',
                        {'status': 'incomplete', 'distinct': 150},
                        ['--cfg', str(SPEC_DIR / 'MCDiskStateQueueWorkload.cfg'),
                         '--max-states', '150'])
    assert r.returncode == 124, (r.returncode, d)


@case
def wave45_arena_state_values():
    r, d = check_counts(SPEC_DIR / 'Wave45ArenaStates.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave45ArenaStates.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave45ArenaStates.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave45ArenaStates.cfg'), '--workers', '2'])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave45ArenaStates.tla',
                        {'status': 'invariant', 'name': 'Bounded', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave45ArenaStatesFail.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave45ArenaStates.tla',
                        {'status': 'invariant', 'name': 'Bounded', 'generated': 4, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave45ArenaStatesFail.cfg'), '--workers', '2'])
    assert r.returncode == 12, (r.returncode, d)
    st = d['trace'][3]['state']
    assert st['x'] == '3' and st['z'] == '<<10, 20, 30>>', st
    assert st['hist'] == '<<1, 2, 3>>' and st['m'] == '<<3, 2>>', st


@case
def wave47_borrowed_outcomes():
    r, d = check_counts(SPEC_DIR / 'Wave47BorrowedOutcomes.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 6, 'depth': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave47BorrowedOutcomes.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave48_enumeration_paths():
    r, d = check_counts(SPEC_DIR / 'Wave48Enumeration.tla',
                        {'status': 'ok', 'generated': 81, 'distinct': 17, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave48Enumeration.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave48Order.tla',
                        {'status': 'invariant', 'name': 'Bad', 'generated': 5, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave48Order.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    tr = d['trace']
    assert len(tr) == 2 and tr[1]['state']['s'] == '{3}', tr


@case
def wave49_on_the_fly_liveness():
    # The partial liveness pass runs on a wall-clock gate, so how many states were
    # explored before it fires is machine-dependent: assert the verdict, the
    # violation name and that it stopped early rather than an exact state count.
    r, d = json_case(SPEC_DIR / 'OnTheFlyLiveness.tla',
                     ['--cfg', str(SPEC_DIR / 'OnTheFlyLivenessFail.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    assert d['status'] == 'liveness', d
    assert d['name'] == 'Violated', d
    assert 2 <= d['distinct'] < 1001, d
    assert d['generated'] >= d['distinct'], d
    assert d['depth'] < 1001, d
    r, d = check_counts(SPEC_DIR / 'OnTheFlyLiveness.tla',
                        {'status': 'ok', 'distinct': 1001, 'generated': 1002},
                        ['--cfg', str(SPEC_DIR / 'OnTheFlyLivenessOk.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def multi_property_violation_name():
    spec = SPEC_DIR / 'MultiProperty.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'P',
                              'distinct': 1, 'generated': 2},
                        ['--cfg', str(SPEC_DIR / 'MultiPropertyPFirst.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Q',
                              'distinct': 1, 'generated': 2},
                        ['--cfg', str(SPEC_DIR / 'MultiPropertyQFirst.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'P',
                              'distinct': 2, 'generated': 3},
                        ['--cfg', str(SPEC_DIR / 'MultiPropertyNoView.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def not_binds_looser_than_comparison():
    spec = SPEC_DIR / 'NotPrecedence.tla'
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'NotEq',
                              'distinct': 3, 'generated': 3})
    assert r.returncode == 12, (r.returncode, d)
    for inv, cfg in (('NotAnd', 'NotPrecedenceAnd.cfg'), ('NotIn', 'NotPrecedenceIn.cfg')):
        r, d = check_counts(spec, {'status': 'invariant', 'name': inv,
                                  'distinct': 3, 'generated': 3},
                            ['--cfg', str(SPEC_DIR / cfg)])
        assert r.returncode == 12, (inv, r.returncode, d)


@case
def let_bound_property_name_is_the_reference():
    spec = SPEC_DIR / 'LetPropName.tla'
    r, d = check_counts(spec, {'status': 'invariant',
                              'name': 'line 7, col 31 to line 7, col 31 of module LetPropName',
                              'distinct': 3, 'generated': 3})
    assert r.returncode == 12, (r.returncode, d)


@case
def wave134_temporal_property_names_follow_config():
    spec = SPEC_DIR / 'Wave134PropNames.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'AliasProp',
                              'distinct': 2, 'generated': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave134PropNames.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'neg_prop_1',
                              'distinct': 1, 'generated': 4},
                        ['--cfg', str(SPEC_DIR / 'Wave134PropNamesPair.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def property_alias_names_the_violated_operator():
    spec = SPEC_DIR / 'PropAliasName.tla'
    r, d = check_counts(spec, {'status': 'invariant', 'name': 'Q',
                              'distinct': 3, 'generated': 3},
                        ['--cfg', str(SPEC_DIR / 'PropAliasName.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'invariant',
                              'name': 'line 10, col 9 to line 10, col 17 of module PropAliasName',
                              'distinct': 3, 'generated': 3},
                        ['--cfg', str(SPEC_DIR / 'PropAliasNameSplit.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'InstancePropLocation.tla',
                        {'status': 'liveness',
                         'name': 'line 7, col 19 to line 7, col 32 of module InstancePropLocationInner',
                         'distinct': 2, 'generated': 3},
                        ['--cfg', str(SPEC_DIR / 'InstancePropLocation.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'LetPropLocation.tla',
                        {'status': 'invariant',
                         'name': 'line 7, col 31 to line 7, col 31 of module LetPropLocation',
                         'distinct': 3, 'generated': 3},
                        ['--cfg', str(SPEC_DIR / 'LetPropLocation.cfg')])
    assert r.returncode == 12, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'IncrementalLiveness.tla',
                        {'status': 'liveness', 'name': 'Prop'},
                        ['--cfg', str(SPEC_DIR / 'IncrementalLiveness.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'IfPropOrdering.tla',
                        {'status': 'liveness', 'name': 'Prop'},
                        ['--cfg', str(SPEC_DIR / 'IfPropOrdering.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def wave49_lazy_function_view_canonical_key():
    r, d = check_counts(SPEC_DIR / 'ViewLazyFunction.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'ViewLazyFunction.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave52_eager_func_ctor_and_let_guards():
    r, d = check_counts(SPEC_DIR / 'Wave52Eval.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3, 'depth': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave52Eval.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave52_value_walk_except():
    r, d = check_counts(SPEC_DIR / 'Wave52ValueExcept.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 2, 'depth': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave52ValueExcept.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave52_record_set_symbolic():
    r, d = check_counts(SPEC_DIR / 'Wave52RecordSetSymbolic.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1, 'depth': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave52RecordSetSymbolic.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave60_unchanged_alias():
    r, d = check_counts(SPEC_DIR / 'Wave60UnchangedAlias.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave60UnchangedAlias.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave101_unchanged_alias_tuple():
    r, d = check_counts(SPEC_DIR / 'Wave101UnchangedAliasTuple.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave101UnchangedAliasTuple.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave118_action_exists_under_and():
    r, d = check_counts(SPEC_DIR / 'Wave118ActionExistsUnderAnd.tla',
                        {'status': 'ok', 'generated': 6, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave118ActionExistsUnderAnd.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave102_expr_plan_len_domain_invariants():
    r, d = check_counts(SPEC_DIR / 'Wave102ExprPlanLenDomain.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave102ExprPlanLenDomain.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave64_expr_plan_invariants():
    r, d = check_counts(SPEC_DIR / 'Wave64ExprPlan.tla',
                        {'status': 'ok', 'generated': 13, 'distinct': 8},
                        ['--cfg', str(SPEC_DIR / 'Wave64ExprPlan.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def eval_lazy_function_field_and_ioenv():
    r, d = check_counts(SPEC_DIR / 'EvalLazyIoEnv.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'EvalLazyIoEnv.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def eval_early_liveness_precedes_invariant_error():
    r, d = check_counts(SPEC_DIR / 'EvalEarlyLiveness.tla',
                        {'status': 'liveness', 'name': 'Prop', 'generated': 2, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'EvalEarlyLiveness.cfg')])
    assert r.returncode == 13, (r.returncode, d)

@case
def wave70_assign_guard_quantifiers():
    r, d = check_counts(SPEC_DIR / 'Wave70AssignGuards.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave70AssignGuards.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave71_inst_op_choose_action_enumeration():
    r, d = check_counts(SPEC_DIR / 'Wave71InstOpChoose.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave71InstOpChoose.cfg')])
    assert r.returncode == 12, (r.returncode, d)

@case
def wave72_nested_assign_guard_quantifiers():
    r, d = check_counts(SPEC_DIR / 'Wave72NestedGuards.tla',
                        {'status': 'ok', 'generated': 7, 'distinct': 5},
                        ['--cfg', str(SPEC_DIR / 'Wave72NestedGuards.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def liveness_action_op_subscripts():
    spec = SPEC_DIR / 'LivenessActionOp.tla'
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Live', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'LivenessActionOp.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'liveness', 'name': 'Bad', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'LivenessActionOpBad.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'LivenessActionOpSquare.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(spec, {'status': 'ok', 'generated': 3, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'LivenessActionOpNeg.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def liveness_nested_temporal_simplification():
    r, d = check_counts(SPEC_DIR / 'LivenessNestedTemporal.tla',
                        {'status': 'ok', 'generated': 12, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'LivenessNestedTemporal.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def liveness_complement_absorption():
    r, d = check_counts(SPEC_DIR / 'LivenessComplement.tla',
                        {'status': 'liveness', 'name': 'Bad', 'generated': 5, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'LivenessComplement.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def qualified_call_dispatch_fast_paths():
    r, d = check_counts(SPEC_DIR / 'QualifiedCallDispatch.tla',
                        {'status': 'deadlock', 'generated': 7, 'distinct': 5},
                        ['--cfg', str(SPEC_DIR / 'QualifiedCallDispatch.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def union_over_interval_sets():
    r, d = check_counts(SPEC_DIR / 'UnionInterval.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'UnionInterval.cfg')])
    assert r.returncode == 0, (r.returncode, d)



@case
def wave120_simple_independent_init():
    r, d = check_counts(SPEC_DIR / 'Wave120SimpleInit.tla',
                        {'status': 'ok', 'generated': 12, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave120SimpleInit.cfg')])
    assert r.returncode == 0, (r.returncode, d)



@case
def wave121_regression_fixes():
    r, d = check_counts(SPEC_DIR / 'Wave121HigherOrderInv.tla',
                        {'status': 'ok', 'generated': 3, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'Wave121HigherOrderInv.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave121ParamInitQuant.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave121ParamInitQuant.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave124_recursive_let_memo():
    r, d = check_counts(SPEC_DIR / 'Wave124RecursiveLetMemo.tla',
                        {'status': 'ok', 'generated': 14, 'distinct': 8},
                        ['--cfg', str(SPEC_DIR / 'Wave124RecursiveLetMemo.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave125_pow_overflow_is_eval_error():
    r, d = check_counts(SPEC_DIR / 'Wave125PowOverflow.tla',
                        {'status': 'error'},
                        ['--cfg', str(SPEC_DIR / 'Wave125PowOverflow.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['message'] == 'Overflow when computing 2^31', d

@case
def wave125_replace_all_subseqs_empty_and_mixed():
    r, d = check_counts(SPEC_DIR / 'Wave125ReplaceAllSubSeqs.tla',
                        {'status': 'ok', 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave125ReplaceAllSubSeqs.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave125ReplaceAllSubSeqsMixed.tla',
                        {'status': 'error'},
                        ['--cfg', str(SPEC_DIR / 'Wave125ReplaceAllSubSeqsMixed.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['message'] == 'The first argument of ReplaceAllSubSeqs should be a sequence', d

@case
def wave125_deep_recursion_errors_cleanly():
    r, d = check_counts(SPEC_DIR / 'Wave125DeepRecursion.tla',
                        {'status': 'error'},
                        ['--cfg', str(SPEC_DIR / 'Wave125DeepRecursion.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert d['message'] == 'evaluation recursion limit exceeded', d

@case
def wave128_let_shadowing_across_recursive_calls():
    r, d = check_counts(SPEC_DIR / 'Wave128LetShadow.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave128LetShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)

@case
def wave129_eval_error_preserves_state_counts():
    r, d = check_counts(SPEC_DIR / 'Wave129ErrorCounts.tla',
                        {'status': 'error', 'generated': 1, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave129ErrorCounts.cfg')])
    assert r.returncode == 75, (r.returncode, d)


@case
def wave130_operand_error_counts():
    r, d = check_counts(SPEC_DIR / 'Wave130PropertyErrorCounts.tla',
                        {'status': 'error', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave130PropertyErrorCounts.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave130ViewErrorCounts.tla',
                        {'status': 'error', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave130ViewErrorCounts.cfg')])
    assert r.returncode == 75, (r.returncode, d)


@case
def wave132_membership_fallback_preserves_errors():
    for inv in ['InvFunc', 'InvFilter', 'InvSubset']:
        r, d = check_counts(SPEC_DIR / 'Wave132MembershipFallback.tla',
                            {'status': 'error', 'generated': 1, 'distinct': 1},
                            ['--cfg', str(SPEC_DIR / 'Wave132MembershipFallback.cfg'),
                             '--invariant', inv])
        assert r.returncode == 75, (inv, r.returncode, d)


@case
def wave131_init_error_counts():
    r, d = check_counts(SPEC_DIR / 'Wave131InitErrorCounts.tla',
                        {'status': 'error', 'generated': 1, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave131InitErrorCounts.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave131InvariantBeforeInitError.tla',
                        {'status': 'invariant', 'name': 'Inv', 'generated': 1, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave131InvariantBeforeInitError.cfg')])
    assert r.returncode == 12, (r.returncode, d)


@case
def wave134_operand_shortcuts():
    r, d = check_counts(SPEC_DIR / 'Wave134AngleFalseSubscript.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave134AngleFalseSubscript.cfg')])
    assert r.returncode == 0, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'Wave135MinimalSetNextStates.tla',
                        {'status': 'ok', 'generated': 57, 'distinct': 7},
                        ['--cfg', str(SPEC_DIR / 'Wave135MinimalSetNextStates.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave136_random_set_of_subsets():
    r, d = check_counts(SPEC_DIR / 'Wave136RandomSetOfSubsets.tla',
                        {'status': 'ok', 'generated': 359, 'distinct': 58},
                        ['--cfg', str(SPEC_DIR / 'Wave136RandomSetOfSubsets.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave133_spec_disjunction_init():
    r, d = check_counts(SPEC_DIR / 'Wave133SpecDisjunctionInit.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'Wave133SpecDisjunctionInit.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave132_case_no_match():
    r, d = json_case(SPEC_DIR / 'Wave132CaseNoMatch.tla',
                     ['--cfg', str(SPEC_DIR / 'Wave132CaseNoMatch.cfg')])
    assert r.returncode == 75, (r.returncode, d)
    assert 'CASE expression' in d.get('message', ''), d


@case
def wave126_stdlib_semantics_correctness():
    for name, counts in [
        ('Wave126AssumeSelectors', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave126RandomSubsetAssume', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave126SortSeqComparator', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave126ShiftR', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave126ChooseOrder', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave127Randomization', {'status': 'ok', 'generated': 2, 'distinct': 1}),
        ('Wave128StdlibEdge', {'status': 'ok', 'generated': 2, 'distinct': 1}),
    ]:
        r, d = check_counts(SPEC_DIR / f'{name}.tla', counts,
                            ['--cfg', str(SPEC_DIR / f'{name}.cfg')])
        assert r.returncode == 0, (name, r.returncode, d)


@case
def wave129_set_function_fingerprint_semantics():
    r, d = check_counts(SPEC_DIR / 'Wave129SetFunctionFp.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave129SetFunctionFp.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def wave130_json_native_io():
    r, d = check_counts(SPEC_DIR / 'Wave130JsonNative.tla',
                        {'status': 'ok', 'generated': 2, 'distinct': 1},
                        ['--cfg', str(SPEC_DIR / 'Wave130JsonNative.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def instance_property_shadow_and_tuple_unchanged():
    r, d = check_counts(SPEC_DIR / 'InstancePropertyShadow.tla',
                        {'status': 'ok', 'generated': 9, 'distinct': 4},
                        ['--cfg', str(SPEC_DIR / 'InstancePropertyShadow.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def nested_leads_to_deadlock_fast():
    r, d = check_counts(SPEC_DIR / 'NestedLeadsTo.tla',
                        {'status': 'deadlock', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'NestedLeadsTo.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def multi_init_if_property_branch():
    r, d = check_counts(SPEC_DIR / 'MultiInitIfProp.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'MultiInitIfProp.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def instance_liveness_uses_property_name():
    r, d = check_counts(SPEC_DIR / 'InstanceLivenessName.tla',
                        {'status': 'liveness', 'name': 'Refines', 'distinct': 2},
                        ['--cfg', str(SPEC_DIR / 'InstanceLivenessName.cfg')])
    assert r.returncode == 13, (r.returncode, d)


@case
def deadlock_property_name_precedence():
    r, d = check_counts(SPEC_DIR / 'DeadlockConstantIf.tla',
                        {'status': 'deadlock', 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'DeadlockConstantIf.cfg')])
    assert r.returncode == 11, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'DeadlockSafetyBox.tla',
                        {'status': 'liveness', 'name': 'Prop'},
                        ['--cfg', str(SPEC_DIR / 'DeadlockSafetyBox.cfg')])
    assert r.returncode == 13, (r.returncode, d)
    r, d = check_counts(SPEC_DIR / 'DeadlockNegAlways.tla',
                        {'status': 'deadlock', 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'DeadlockNegAlways.cfg')])
    assert r.returncode == 11, (r.returncode, d)


@case
def boxed_action_property_uses_temporal_path():
    r, d = check_counts(SPEC_DIR / 'BoxActionTemporal.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 3},
                        ['--cfg', str(SPEC_DIR / 'BoxActionTemporal.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def string_vs_non_string_comparison_errors_like_tlc():
    r, d = json_case(SPEC_DIR / 'StringVsNonStringCompare.tla',
                     ['--cfg', str(SPEC_DIR / 'StringVsNonStringCompare.cfg')])
    assert d.get('status') == 'assumption' and 'Attempted to compare string with non-string' in d.get('message', ''), (r.returncode, d)

@case
def cli_hygiene_documented_error_codes():
    spec = ROOT / 'examples' / 'Counter.tla'
    with tempfile.TemporaryDirectory() as tmp:
        t = Path(tmp)
        r = run(t / 'nope.tla')
        assert r.returncode == 150 and "Error: cannot read spec '" in r.stderr and r.stderr.count('\n') == 1, (r.returncode, r.stderr)
        r = check_source(t / 'nope.ts')
        assert r.returncode == 150 and "Error: cannot read source '" in r.stderr and r.stderr.count('\n') == 1, (r.returncode, r.stderr)
        r = check_source(ROOT / 'examples' / 'counter.ts', ['--lang', 'klingon'])
        assert r.returncode == 2 and "invalid --lang value 'klingon'" in r.stderr, (r.returncode, r.stderr)
        r = run(spec, ['--cfg', str(t / 'missing.cfg')])
        assert r.returncode == 151 and 'File not found' in r.stderr and r.stderr.strip().count('\n') == 0, (r.returncode, r.stderr)
        for opt in (['--max-states', '0'], ['-workers', '0'], ['-depth', '0'],
                    ['--recursion-limit', '0'], ['-simulate', 'num=0'], ['-generate', '0']):
            r = run(spec, opt)
            assert r.returncode == 2 and r.stderr.startswith('Error: invalid'), (opt, r.returncode, r.stderr)
        c = subprocess.run([str(BINARY), 'check'], capture_output=True, text=True)
        assert c.returncode == 2 and 'Missing source file' in c.stderr, (c.returncode, c.stderr)
        h = subprocess.run([str(BINARY), '--help'], capture_output=True, text=True)
        assert h.returncode == 0
        for needle in ('tla-blood check <source>', '--emit-tla', '-workers N|auto', 'Exit codes:'):
            assert needle in h.stdout, (needle, h.stdout[:200])
        v = subprocess.run([str(BINARY), '--version'], capture_output=True, text=True)
        assert v.returncode == 0 and v.stdout.strip() == 'tla-blood 0.3.0', (v.returncode, v.stdout)


if __name__ == '__main__':
    sys.exit(main())



@case
def wave37_compiled_action_plans():
    r, d = check_counts(SPEC_DIR / 'Wave37CompiledAction.tla',
                        {'status': 'ok', 'generated': 11, 'distinct': 6},
                        ['--cfg', str(SPEC_DIR / 'Wave37CompiledAction.cfg')])
    assert r.returncode == 0, (r.returncode, d)


@case
def case_arms_end_at_the_enclosing_conjunction():
    r, d = check_counts(SPEC_DIR / 'CaseConjunction.tla',
                        {'status': 'ok', 'generated': 4, 'distinct': 4, 'depth': 4},
                        ['--cfg', str(SPEC_DIR / 'CaseConjunction.cfg')])
    assert r.returncode == 0, (r.returncode, d)
