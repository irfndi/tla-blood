#!/usr/bin/env bash
# Verify every version literal agrees with package.blood (the single source of
# truth). Usage: scripts/check-version.sh [ROOT]   (BINARY=./tla-blood also checks --version)
set -euo pipefail

if [ -n "${1:-}" ]; then
  root="$1"
else
  root="$(git rev-parse --show-toplevel 2>/dev/null || pwd)"
fi
cd "$root"

pkg="$(sed -n 's/^[[:space:]]*version:[[:space:]]*"\([^"]*\)".*/\1/p' package.blood | head -n1)"
if [ -z "$pkg" ]; then
  echo "error: could not read version from package.blood" >&2
  exit 1
fi

fail=0
if [ -f src/main.blood ]; then
  mainv="$(sed -n 's/^const TOOL_VERSION: str = "\([^"]*\)".*/\1/p' src/main.blood | head -n1)"
  if [ "$mainv" != "$pkg" ]; then
    echo "error: src/main.blood TOOL_VERSION '${mainv}' != package.blood '${pkg}'" >&2
    fail=1
  fi
fi

if [ -f src/report.blood ]; then
  bad="$(grep -o 'tla-blood [0-9][0-9A-Za-z.-]*' src/report.blood | awk '{print $2}' | sort -u | grep -vx "$pkg" || true)"
  if [ -n "$bad" ]; then
    echo "error: src/report.blood has version literals not matching package.blood '${pkg}': $(echo "$bad" | tr '\n' ' ')" >&2
    fail=1
  fi
  if ! grep -q 'tla-blood [0-9]' src/report.blood && ! grep -q '\${TOOL_VERSION}' src/report.blood; then
    echo "error: src/report.blood has neither a 'tla-blood <version>' literal nor \${TOOL_VERSION} interpolation" >&2
    fail=1
  fi
fi

if [ -n "${BINARY:-}" ] && [ -x "$BINARY" ]; then
  got="$("$BINARY" --version 2>/dev/null | head -n1 || true)"
  want="tla-blood $pkg"
  if [ "$got" != "$want" ]; then
    echo "error: $BINARY --version says '${got}', expected '${want}'" >&2
    fail=1
  fi
fi

# The Blood toolchain version pinned in CI/release must match the version the
# docs advertise and the one render-assets.py stamps into the SVGs.
pinned=""
for wf in .github/workflows/ci.yml .github/workflows/release.yml; do
  if [ -f "$wf" ]; then
    v="$(sed -n 's/^[[:space:]]*BLOOD_VERSION:[[:space:]]*"\([^"]*\)".*/\1/p' "$wf" | head -n1)"
    if [ -z "$v" ]; then
      echo "error: $wf does not declare a BLOOD_VERSION" >&2
      fail=1
    elif [ -n "$pinned" ] && [ "$v" != "$pinned" ]; then
      echo "error: $wf pins Blood '${v}' but another workflow pins '${pinned}'" >&2
      fail=1
    else
      pinned="$v"
    fi
  fi
done

if [ -n "$pinned" ] && [ -f install.sh ]; then
  installer_v="$(sed -n 's/^BLOOD_PINNED_VERSION="\([^"]*\)".*/\1/p' install.sh | head -n1)"
  if [ -z "$installer_v" ]; then
    echo "error: install.sh does not declare BLOOD_PINNED_VERSION" >&2
    fail=1
  elif [ "$installer_v" != "$pinned" ]; then
    echo "error: install.sh pins Blood '${installer_v}' but workflows pin '${pinned}'" >&2
    fail=1
  fi
fi

if [ -n "$pinned" ] && [ -f README.md ]; then
  readme_v="$(sed -n 's/.*Blood.*toolchain (v\([0-9][0-9A-Za-z.-]*\).*/\1/p' README.md | head -n1)"
  if [ -z "$readme_v" ]; then
    echo "error: README.md does not declare a required Blood toolchain version" >&2
    fail=1
  elif [ "$readme_v" != "$pinned" ]; then
    echo "error: README.md declares Blood '${readme_v}' but workflows pin '${pinned}'" >&2
    fail=1
  fi
  readme_badge="$(sed -n 's/.*language Blood \([0-9][0-9A-Za-z.-]*\).*/\1/p' README.md | head -n1)"
  if [ -n "$readme_badge" ] && [ "$readme_badge" != "$pinned" ]; then
    echo "error: README.md badge alt text declares Blood '${readme_badge}' but workflows pin '${pinned}'" >&2
    fail=1
  fi
fi

if [ -n "$pinned" ] && [ -f scripts/render-assets.py ]; then
  render_v="$(sed -n 's/^BLOOD_VERSION = "\([^"]*\)".*/\1/p' scripts/render-assets.py | head -n1)"
  if [ -z "$render_v" ]; then
    echo "error: scripts/render-assets.py does not declare BLOOD_VERSION" >&2
    fail=1
  elif [ "$render_v" != "$pinned" ]; then
    echo "error: scripts/render-assets.py declares Blood '${render_v}' but workflows pin '${pinned}'" >&2
    fail=1
  fi
fi

if [ "$fail" -eq 0 ]; then
  echo "versions consistent at $pkg"
fi
exit "$fail"
