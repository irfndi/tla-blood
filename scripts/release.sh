#!/usr/bin/env bash
# Cut a release: bump the version in package.blood (and the TOOL_VERSION and
# version-literal sources in src/main.blood and src/report.blood), rotate CHANGELOG.md, commit, tag vX.Y.Z
# and push. Pushing the tag runs .github/workflows/release.yml, which verifies
# the tag, builds/tests the binary and publishes the GitHub release with
# generated notes.
#
# Usage: scripts/release.sh <version> [--dry-run]
#   <version>  SemVer without a leading "v" (e.g. 0.0.2 or 0.1.0-rc.1)
set -euo pipefail

usage() {
  sed -n '2,10p' "$0" | sed 's/^# \{0,1\}//'
  exit "${1:-1}"
}

version=""
dry_run=0
for arg in "$@"; do
  case "$arg" in
    -h|--help) usage 0 ;;
    --dry-run) dry_run=1 ;;
    -*) echo "error: unknown option '$arg'" >&2; usage 1 ;;
    *)
      if [ -n "$version" ]; then echo "error: only one version argument is accepted" >&2; usage 1; fi
      version="${arg#v}"
      ;;
  esac
done

if [ -z "$version" ]; then
  echo "error: missing version (e.g. scripts/release.sh 0.0.2)" >&2
  usage 1
fi

if ! printf '%s' "$version" | grep -Eq '^[0-9]+\.[0-9]+\.[0-9]+(-[0-9A-Za-z.-]+)?$'; then
  echo "error: '$version' is not SemVer (expected MAJOR.MINOR.PATCH[-prerelease])" >&2
  exit 1
fi

root="$(git rev-parse --show-toplevel)"
cd "$root"

# Serialize concurrent release runs for this checkout (fail fast instead of racing).
lock_file="$(git rev-parse --git-dir)/tla-release.lock"
lock_dir=""
tmp_changelog=""
cleanup() {
  [ -n "$tmp_changelog" ] && rm -f -- "$tmp_changelog" 2>/dev/null || :
  [ -n "$lock_dir" ] && rmdir -- "$lock_dir" 2>/dev/null || :
}
trap cleanup EXIT
if command -v flock >/dev/null 2>&1; then
  exec 9>"$lock_file"
  if ! flock -n 9; then
    echo "error: another release is already in progress (lock $lock_file is held)" >&2
    exit 1
  fi
else
  lock_dir="$lock_file.d"
  if ! mkdir -- "$lock_dir" 2>/dev/null; then
    echo "error: another release is already in progress (lock $lock_dir is held)" >&2
    exit 1
  fi
fi

current="$(sed -n 's/^[[:space:]]*version:[[:space:]]*"\([^"]*\)".*/\1/p' package.blood | head -n1)"
if [ -z "$current" ]; then
  echo "error: could not read version from package.blood" >&2
  exit 1
fi

# A version already committed+tagged locally but not pushed is resumed:
# the missing push is completed instead of refusing as "already at".
resume=0
if [ "$version" = "$current" ]; then
  if git rev-parse -q --verify "refs/tags/v$version" >/dev/null; then
    resume=1
    if ! grep -q "^## \[$version\]" CHANGELOG.md; then
      echo "error: package.blood is already at $version but CHANGELOG.md has no [$version] section" >&2
      exit 1
    fi
  else
    echo "error: package.blood is already at $version; pass the next version" >&2
    exit 1
  fi
else
  newest="$(printf '%s\n%s\n' "$current" "$version" | sort -V | tail -n1)"
  if [ "$newest" != "$version" ]; then
    echo "error: $version is not newer than current version $current" >&2
    exit 1
  fi
  if git rev-parse -q --verify "refs/tags/v$version" >/dev/null; then
    echo "error: tag v$version already exists locally" >&2
    exit 1
  fi
  if [ -n "$(git ls-remote --tags origin "refs/tags/v$version" 2>/dev/null)" ]; then
    echo "error: tag v$version already exists on origin" >&2
    exit 1
  fi
fi
if [ -n "$(git status --porcelain)" ]; then
  echo "error: working tree is not clean; commit or stash first" >&2
  exit 1
fi

branch="$(git symbolic-ref --short HEAD)"
if [ "$branch" != "main" ]; then
  echo "error: releases are cut from main (currently on $branch)" >&2
  exit 1
fi

if [ "$resume" -eq 0 ] && ! grep -q '^## \[Unreleased\]' CHANGELOG.md; then
  echo "error: CHANGELOG.md has no '## [Unreleased]' section" >&2
  exit 1
fi

date_utc="$(date -u +%F)"
tag="v$version"

if [ "$dry_run" -eq 1 ]; then
  if [ "$resume" -eq 1 ]; then
    echo "dry run: resume push of existing $tag"
    echo "  push main and tag $tag (triggers the release workflow)"
  else
    echo "dry run: $current -> $version"
    echo "  update package.blood, src/main.blood TOOL_VERSION and any src/report.blood version literals to \"$version\" (a report that interpolates \${TOOL_VERSION} follows automatically)"
    echo "  rotate CHANGELOG.md: add '## [$version] - $date_utc' under Unreleased"
    echo "  commit 'chore(release): $tag'"
    echo "  tag $tag and push main + tag (triggers the release workflow)"
  fi
  exit 0
fi

if [ "$resume" -eq 0 ]; then
  python3 - "$current" "$version" <<'PY'
import re, sys
from pathlib import Path

cur, new = sys.argv[1], sys.argv[2]
pkg = Path("package.blood")
text = pkg.read_text()
pkg_updated, n = re.subn(r'(^\s*version:\s*")[^"]*(")',
                         lambda m: m.group(1) + new + m.group(2), text, count=1, flags=re.M)
if n != 1:
    raise SystemExit("error: version entry not found in package.blood")

main = Path("src/main.blood")
text = main.read_text()
main_updated, n = re.subn(r'(const TOOL_VERSION: str = ")[^"]*(")',
                          lambda m: m.group(1) + new + m.group(2), text, count=1)
if n != 1:
    raise SystemExit("error: TOOL_VERSION not found in src/main.blood")

report = Path("src/report.blood")
report_updated = None
if report.exists():
    text = report.read_text()
    updated, n = re.subn(r'tla-blood ' + re.escape(cur) + r'(?=[)",\s])', 'tla-blood ' + new, text)
    if n > 0:
        report_updated = updated
    elif "${TOOL_VERSION}" in text:
        pass
    else:
        stale = sorted(set(re.findall(r'tla-blood (\d[0-9A-Za-z.-]*)', text)))
        if stale:
            raise SystemExit("error: src/report.blood has tla-blood version literals ("
                             + ", ".join(stale) + ") but none matches current " + cur
                             + "; update them or interpolate ${TOOL_VERSION}")
        raise SystemExit("error: no version source found in src/report.blood "
                         "(expected 'tla-blood <version>' literals or ${TOOL_VERSION} interpolation)")

pkg.write_text(pkg_updated)
main.write_text(main_updated)
if report_updated is not None:
    report.write_text(report_updated)
PY

  tmp_changelog="$(mktemp "${TMPDIR:-/tmp}/tla-release-changelog.XXXXXX")"
  awk -v version="$version" -v date="$date_utc" '
    !done && /^## \[Unreleased\]/ {
      print
      print ""
      print "## [" version "] - " date
      done = 1
      next
    }
    { print }
  ' CHANGELOG.md > "$tmp_changelog"
  mv "$tmp_changelog" CHANGELOG.md
  tmp_changelog=""

  sed -i.bak "s|^\[Unreleased\]: .*|[Unreleased]: https://github.com/irfndi/tla-blood/compare/$tag...HEAD|" CHANGELOG.md
  rm -f CHANGELOG.md.bak

  if ! grep -q "^\[$version\]: " CHANGELOG.md; then
    tmp_changelog="$(mktemp "${TMPDIR:-/tmp}/tla-release-changelog.XXXXXX")"
    awk -v version="$version" -v tag="$tag" '
      !done && /^\[[0-9]+\.[0-9]+\.[0-9]+/ {
        print "[" version "]: https://github.com/irfndi/tla-blood/releases/tag/" tag
        done = 1
      }
      { print }
      END {
        if (!done) {
          print ""
          print "[" version "]: https://github.com/irfndi/tla-blood/releases/tag/" tag
        }
      }
    ' CHANGELOG.md > "$tmp_changelog"
    mv "$tmp_changelog" CHANGELOG.md
    tmp_changelog=""
  fi

  git add package.blood CHANGELOG.md src/main.blood
  if [ -f src/report.blood ]; then
    git add src/report.blood
  fi
  git commit -m "chore(release): $tag"
  git tag -a "$tag" -m "tla-blood $tag"
fi

git push origin main
if [ -z "$(git ls-remote --tags origin "refs/tags/$tag" 2>/dev/null)" ]; then
  git push origin "$tag"
else
  echo "Tag $tag already exists on origin; skipping tag push."
fi

echo "Pushed $tag. The Release workflow will verify the tag, build, test and publish the GitHub release."
