#!/usr/bin/env python3
"""Generate docs/assets/*.svg from a real tla-blood binary run.

Usage: python3 scripts/render-assets.py [--bin ./tla-blood]

Every terminal line in demo.svg comes from executing the binary on the committed
examples; nothing is mocked. Re-run after changing the CLI output.
"""
from __future__ import annotations

import argparse
import re
import subprocess
import sys
from html import escape
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
ASSETS = ROOT / "docs" / "assets"
BLOOD_VERSION = "0.0.21"


def package_version() -> str:
    text = (ROOT / "package.blood").read_text()
    match = re.search(r'version:\s*"([^"]+)"', text)
    if not match:
        raise SystemExit("could not read version from package.blood")
    return match.group(1)


def run(binary: Path, args: list[str]) -> tuple[int, list[str]]:
    proc = subprocess.run(
        [str(binary), *args],
        cwd=ROOT,
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        text=True,
    )
    lines = proc.stdout.splitlines()
    return proc.returncode, lines


def classify(line: str, kind: str) -> str:
    if kind != "out":
        return kind
    if line.startswith("Error:"):
        return "error"
    if "No error has been found" in line:
        return "ok"
    if line.startswith("State ") or line.startswith("The behavior"):
        return "state"
    if "states generated" in line:
        return "summary"
    if line.startswith("/\\") or line.startswith("/ "):
        return "var"
    return "out"


def render_line(line: str, kind: str, x: int, y: int, css_class: str, delay: float) -> str:
    if not line:
        return f'<g class="line" style="animation-delay:{delay:.2f}s"><text x="{x}" y="{y}">&#160;</text></g>'

    if kind == "prompt":
        cmd = line[2:] if line.startswith("$ ") else line
        inner = (
            f'<tspan class="prompt">$ </tspan>'
            f'<tspan class="cmd">{escape(cmd)}</tspan>'
        )
    elif kind == "var":
        m = re.match(r"^(/\\\s+)([A-Za-z_][A-Za-z0-9_]*)(\s=\s)(.*)$", line)
        if m:
            inner = (
                f'<tspan class="op">{escape(m.group(1))}</tspan>'
                f'<tspan class="key">{escape(m.group(2))}</tspan>'
                f'<tspan class="op">{escape(m.group(3))}</tspan>'
                f'<tspan class="val">{escape(m.group(4))}</tspan>'
            )
        else:
            inner = escape(line)
    elif kind == "state":
        m = re.match(r"^(State \d+:)(.*)$", line)
        if m:
            inner = f'<tspan class="state">{escape(m.group(1))}</tspan><tspan class="state-rest">{escape(m.group(2))}</tspan>'
        else:
            inner = f'<tspan class="state-rest">{escape(line)}</tspan>'
    else:
        inner = escape(line)

    return (
        f'<g class="line" style="animation-delay:{delay:.2f}s">'
        f'<text x="{x}" y="{y}" class="{css_class}">{inner}</text></g>'
    )


def demo_svg(binary: Path) -> str:
    version = package_version()
    counter_code, counter = run(binary, ["examples/Counter.tla"])
    store_code, store = run(binary, ["examples/Store.tla"])
    ts_code, ts_out = run(binary, ["check", "examples/counter.ts"])
    py_code, py_out = run(binary, ["check", "examples/counter.py"])
    go_code, go_out = run(binary, ["check", "examples/counter.go"])
    java_code, java_out = run(binary, ["check", "examples/Counter.java"])

    if counter_code != 0:
        raise SystemExit(f"Counter.tla exited {counter_code}, expected 0")
    if store_code != 12:
        raise SystemExit(f"Store.tla exited {store_code}, expected 12")
    if ts_code != 0:
        raise SystemExit(f"counter.ts exited {ts_code}, expected 0")
    if py_code != 0:
        raise SystemExit(f"counter.py exited {py_code}, expected 0")
    if go_code != 0:
        raise SystemExit(f"counter.go exited {go_code}, expected 0")
    if java_code != 0:
        raise SystemExit(f"Counter.java exited {java_code}, expected 0")

    entries: list[tuple[str, str]] = []
    entries.append(("prompt", "$ ./tla-blood examples/Counter.tla"))
    entries.extend((classify(line, "out"), line) for line in counter)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-ok", str(counter_code)))
    entries.append(("blank", ""))
    entries.append(("prompt", "$ ./tla-blood examples/Store.tla"))
    entries.extend((classify(line, "out"), line) for line in store)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-err", str(store_code)))
    entries.append(("blank", ""))
    entries.append(("prompt", "$ ./tla-blood check examples/counter.ts"))
    entries.extend((classify(line, "out"), line) for line in ts_out)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-ok", str(ts_code)))
    entries.append(("blank", ""))
    entries.append(("prompt", "$ ./tla-blood check examples/counter.py"))
    entries.extend((classify(line, "out"), line) for line in py_out)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-ok", str(py_code)))
    entries.append(("blank", ""))
    entries.append(("prompt", "$ ./tla-blood check examples/counter.go"))
    entries.extend((classify(line, "out"), line) for line in go_out)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-ok", str(go_code)))
    entries.append(("blank", ""))
    entries.append(("prompt", "$ ./tla-blood check examples/Counter.java"))
    entries.extend((classify(line, "out"), line) for line in java_out)
    entries.append(("prompt", "$ echo $?"))
    entries.append(("exit-ok", str(java_code)))

    width = 900
    pad_x = 26
    top = 66
    line_h = 19
    font_size = 13
    height = top + len(entries) * line_h + 26

    parts: list[str] = []
    parts.append(
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{width}" height="{height}" '
        f'viewBox="0 0 {width} {height}" role="img" '
        f'aria-label="tla-blood v{version} checking examples/Counter.tla, examples/Store.tla and the TS/Python/Go/Java source examples">'
    )
    parts.append(
        """<style>
  .bg { fill: #0d1117; }
  .titlebar { fill: #161b22; }
  .border { stroke: #30363d; fill: none; }
  text { font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", monospace; font-size: 13px; fill: #c9d1d9; }
  .title { font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, "Liberation Mono", monospace; font-size: 12.5px; fill: #8b949e; }
  .prompt { fill: #3fb950; font-weight: 700; }
  .cmd { fill: #f0f6fc; font-weight: 600; }
  .ok { fill: #3fb950; font-weight: 600; }
  .error { fill: #ff7b72; font-weight: 700; }
  .state { fill: #d29922; font-weight: 700; }
  .state-rest { fill: #d29922; }
  .summary, .out { fill: #8b949e; }
  .exit-ok { fill: #3fb950; font-weight: 700; }
  .exit-err { fill: #ff7b72; font-weight: 700; }
  .op { fill: #6e7681; }
  .key { fill: #79c0ff; }
  .val { fill: #c9d1d9; }
  .line { opacity: 0; animation: reveal 0.22s ease-out forwards; }
  @keyframes reveal { from { opacity: 0; transform: translateY(2px); } to { opacity: 1; transform: translateY(0); } }
  .cursor { fill: #c9d1d9; opacity: 0; animation: blink 1s steps(1) infinite, show 0.01s linear forwards; }
  @keyframes blink { 0%, 49% { opacity: 0.85; } 50%, 100% { opacity: 0; } }
  @keyframes show { to { opacity: 0.85; } }
</style>"""
    )
    parts.append(f'<rect class="bg" x="0.5" y="0.5" width="{width - 1}" height="{height - 1}" rx="14"/>')
    parts.append(f'<path class="titlebar" d="M0.5 14.5 A14 14 0 0 1 14.5 0.5 H{width - 14.5} A14 14 0 0 1 {width - 0.5} 14.5 V42 H0.5 Z"/>')
    parts.append(f'<rect class="border" x="0.5" y="0.5" width="{width - 1}" height="{height - 1}" rx="14"/>')
    parts.append('<line class="border" x1="0.5" y1="42" x2="%d" y2="42"/>' % (width - 1))
    for i, color in enumerate(["#ff5f56", "#ffbd2e", "#27c93f"]):
        parts.append(f'<circle cx="{22 + i * 20}" cy="21" r="6" fill="{color}"/>')
    parts.append(f'<text class="title" x="{width // 2}" y="25" text-anchor="middle">tla-blood v{escape(version)} — real output · specs and source code</text>')

    delay = 0.25
    for idx, (kind, line) in enumerate(entries):
        y = top + idx * line_h
        if kind == "blank":
            parts.append(f'<g class="line" style="animation-delay:{delay:.2f}s"><text x="{pad_x}" y="{y}">&#160;</text></g>')
        else:
            css_class = kind if kind in ("prompt", "ok", "error", "state", "summary", "exit-ok", "exit-err", "out") else "out"
            if kind == "var":
                css_class = "out"
            parts.append(render_line(line, kind, pad_x, y, css_class, delay))
        step = 0.18 if kind == "prompt" else (0.075 if kind != "blank" else 0.03)
        delay += step

    last_y = top + (len(entries) - 1) * line_h
    parts.append(
        f'<rect class="cursor" x="{pad_x + 9}" y="{last_y - 12}" width="8" height="15" '
        f'style="animation-delay:{delay + 0.1:.2f}s,{delay + 0.1:.2f}s"/>'
    )
    parts.append("</svg>")
    return "\n".join(parts) + "\n"


def badge(x: int, label: str, value: str, color: str, char_w: float = 7.2) -> tuple[str, int]:
    pad = 10
    lw = int(len(label) * char_w + pad * 2)
    vw = int(len(value) * char_w + pad * 2)
    w = lw + vw
    h = 26
    r = 6
    out = []
    out.append(f'<g transform="translate({x},0)">')
    out.append(
        f'<path d="M{r} 0 H{lw} V{h} H{r} A{r} {r} 0 0 1 0 {h - r} V{r} A{r} {r} 0 0 1 {r} 0 Z" fill="#21262d"/>'
    )
    out.append(f'<path d="M{lw} 0 H{w - r} A{r} {r} 0 0 1 {w} {r} V{h - r} A{r} {r} 0 0 1 {w - r} {h} H{lw} Z" fill="{color}"/>')
    out.append(f'<text x="{lw / 2:.1f}" y="17" text-anchor="middle" class="label">{escape(label)}</text>')
    out.append(f'<text x="{lw + vw / 2:.1f}" y="17" text-anchor="middle" class="value">{escape(value)}</text>')
    out.append("</g>")
    return "\n".join(out), w


def badges_svg() -> str:
    version = package_version()
    specs = [
        ("version", f"v{version}", "#1f6feb"),
        ("language", f"Blood {BLOOD_VERSION}", "#b62324"),
        ("license", "PolyForm NC 1.0.0", "#238636"),
        ("status", "pre-alpha", "#9a6700"),
    ]
    gap = 8
    x = 0
    chunks = []
    for label, value, color in specs:
        chunk, w = badge(x, label, value, color)
        chunks.append(chunk)
        x += w + gap
    total = x - gap
    height = 26
    body = "\n".join(chunks)
    return (
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{total}" height="{height}" '
        f'viewBox="0 0 {total} {height}" role="img" aria-label="tla-blood badges">\n'
        "<style>\n"
        "  text { font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, \"Liberation Mono\", monospace; font-size: 11.5px; }\n"
        "  .label { fill: #c9d1d9; }\n"
        "  .value { fill: #ffffff; font-weight: 700; }\n"
        "</style>\n"
        f"{body}\n</svg>\n"
    )


def architecture_svg() -> str:
    w, h = 920, 470
    box_w, box_h = 190, 74

    def box(x: int, y: int, title: str, lines: list[str], fill: str = "#161b22", stroke: str = "#30363d",
            title_fill: str = "#f0f6fc", dashed: bool = False) -> str:
        dash = ' stroke-dasharray="6 5"' if dashed else ""
        out = [
            f'<rect x="{x}" y="{y}" width="{box_w}" height="{box_h}" rx="10" fill="{fill}" stroke="{stroke}" stroke-width="1.5"{dash}/>',
            f'<text x="{x + box_w / 2:.1f}" y="{y + 24}" text-anchor="middle" class="boxtitle" fill="{title_fill}">{escape(title)}</text>',
        ]
        for i, line in enumerate(lines):
            out.append(f'<text x="{x + box_w / 2:.1f}" y="{y + 44 + i * 16}" text-anchor="middle" class="boxline">{escape(line)}</text>')
        return "\n".join(out)

    def arrow(x1: int, y1: int, x2: int, y2: int, label: str = "", color: str = "#8b949e", dashed: bool = False) -> str:
        dash = ' stroke-dasharray="5 5"' if dashed else ""
        marker = "arrow-planned" if dashed else "arrow"
        mid_x, mid_y = (x1 + x2) // 2, (y1 + y2) // 2 - 8
        lab = (
            f'<text x="{mid_x}" y="{mid_y}" text-anchor="middle" class="arrowlabel">{escape(label)}</text>'
            if label else ""
        )
        return (
            f'<line x1="{x1}" y1="{y1}" x2="{x2}" y2="{y2}" stroke="{color}" stroke-width="1.6" '
            f'marker-end="url(#{marker})"{dash}/>\n{lab}'
        )

    parts = [
        f'<svg xmlns="http://www.w3.org/2000/svg" width="{w}" height="{h}" viewBox="0 0 {w} {h}" role="img" aria-label="tla-blood architecture">',
        """<defs>
  <marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
    <path d="M0 0 L10 5 L0 10 z" fill="#8b949e"/>
  </marker>
  <marker id="arrow-planned" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse">
    <path d="M0 0 L10 5 L0 10 z" fill="#d29922"/>
  </marker>
</defs>""",
        """<style>
  text { font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", Helvetica, Arial, sans-serif; }
  .heading { font-size: 13px; font-weight: 700; fill: #8b949e; letter-spacing: 0.06em; }
  .boxtitle { font-family: ui-monospace, SFMono-Regular, Menlo, Consolas, monospace; font-size: 13.5px; font-weight: 700; }
  .boxline { font-size: 11.5px; fill: #8b949e; }
  .arrowlabel { font-size: 11px; fill: #8b949e; }
  .planned { font-size: 11px; fill: #d29922; }
</style>""",
        f'<rect x="0" y="0" width="{w}" height="{h}" rx="14" fill="#0d1117"/>',
        '<rect x="0.5" y="0.5" width="919" height="469" rx="14" fill="none" stroke="#30363d"/>',
        '<text x="26" y="34" class="heading">INPUT</text>',
        '<text x="254" y="34" class="heading">FRONT END</text>',
        '<text x="482" y="34" class="heading">ENGINE</text>',
        '<text x="710" y="34" class="heading">OUTPUT</text>',
    ]
    # column 1
    parts.append(box(26, 54, "examples/*.tla", [".tla modules", "TLA+ subset"]))
    parts.append(box(26, 156, "examples/*.cfg", ["SPECIFICATION / INIT", "NEXT / INVARIANT"]))
    parts.append(box(26, 288, "source files", ["TS/JS · Python · Go · Java", "more languages next"]))
    # column 2
    parts.append(box(254, 54, "lexer.blood", ["tokens", "comments"]))
    parts.append(box(254, 156, "parser.blood", ["recursive descent", "ast.blood"]))
    parts.append(box(254, 288, "source frontends", ["ts/py/go/java → ir.blood", "build_model → tla_emit"]))
    # column 3
    parts.append(box(482, 54, "eval.blood", ["relational actions", "value.blood"]))
    parts.append(box(482, 156, "checker.blood", ["BFS + distinct table", "invariants, parent links"]))
    parts.append(box(482, 288, "cfg.blood", ["SPECIFICATION / INIT", "NEXT / INVARIANT"]))
    # column 4
    parts.append(box(710, 54, "report.blood", ["TLC trace · JSON", "report bundle"]))
    parts.append(box(710, 156, "main.blood", ["CLI flags, exit codes", "0 · 12 · 2 · 75 · 150 · 151"]))
    # arrows
    parts.append(arrow(216, 91, 254, 91))
    parts.append(arrow(216, 193, 254, 193))
    parts.append(arrow(349, 128, 349, 156))
    parts.append(arrow(444, 193, 482, 193))
    parts.append(arrow(444, 91, 482, 91))
    parts.append(arrow(672, 91, 710, 91))
    parts.append(arrow(672, 193, 710, 193))
    parts.append(arrow(216, 325, 254, 325))
    parts.append(arrow(349, 288, 349, 230, "emits TLA+"))
    parts.append(arrow(577, 193, 577, 230))
    parts.append(arrow(577, 230, 577, 288))
    parts.append('<text x="26" y="428" class="planned">v0.2.0 ships the TS/JS, Python, Go and Java frontends: extract → finite-state model → TLA+ → the same engine.</text>')
    parts.append('<text x="26" y="448" class="boxline">Every .blood file compiles together into one native binary with the Blood 0.0.21 toolchain; no Java, no TLC.</text>')
    parts.append("</svg>")
    return "\n".join(parts) + "\n"


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--bin", default="./tla-blood", help="path to a built tla-blood binary")
    parser.add_argument("--only", choices=["demo", "badges", "architecture"], help=argparse.SUPPRESS)
    args = parser.parse_args()

    binary = Path(args.bin)
    if not binary.is_absolute():
        binary = ROOT / binary
    if not binary.exists():
        print(f"error: {binary} does not exist; build it with `blood build tla_blood.main -o ./tla-blood`", file=sys.stderr)
        return 1

    ASSETS.mkdir(parents=True, exist_ok=True)
    if args.only in (None, "demo"):
        (ASSETS / "demo.svg").write_text(demo_svg(binary))
        print("wrote docs/assets/demo.svg")
    if args.only in (None, "badges"):
        (ASSETS / "badges.svg").write_text(badges_svg())
        print("wrote docs/assets/badges.svg")
    if args.only in (None, "architecture"):
        (ASSETS / "architecture.svg").write_text(architecture_svg())
        print("wrote docs/assets/architecture.svg")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
