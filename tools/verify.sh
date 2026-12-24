#!/bin/sh
# Full verification pass: Blood unit tests, e2e suite, differential fuzz.
set -e
cd "$(dirname "$0")/.."
export PATH="$HOME/.blood/bin:$PATH"
blood check
blood test
python3 tools/e2e.py --build
if command -v everystate >/dev/null 2>&1; then
  python3 tools/fuzz_everystate.py --seeds 200 --workdir "${TMPDIR:-/tmp}/tla-blood-fuzz"
else
  echo "everystate not on PATH; skipping differential fuzz"
fi
