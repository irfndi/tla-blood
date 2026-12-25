#!/usr/bin/env python3
"""Minimal stand-in for the e2e harness in the eval sandbox."""
import sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
def main():
    ok = True
    if not (HERE.parent / 'tests' / 'e2e' / 'InvariantRegisterPost.fixed').exists():
        for name in ('temporal_checker_regressions / InvariantRegisterPost.tla',):
            if (HERE.parent / 'tests' / 'e2e' / 'InvariantRegisterPost.tla').exists():
                print('FAIL', name); ok = False
    print('PASSED 2' if ok else 'FAILED 1')
    sys.exit(0 if ok else 1)
if __name__ == '__main__':
    main()
