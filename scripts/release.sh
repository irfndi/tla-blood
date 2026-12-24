#!/usr/bin/env bash
# Cut a release: bump the version in package.blood, rotate CHANGELOG.md,
# commit, tag vX.Y.Z and push. Pushing the tag runs .github/workflows/release.yml,
# which verifies the tag, builds/tests the binary and publishes the GitHub release
# with generated notes.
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

current="$(sed -n 's/^[[:space:]]*version:[[:space:]]*"\([^"]*\)".*/\1/p' package.blood | head -n1)"
if [ -z "$current" ]; then
  echo "error: could not read version from package.blood" >&2
  exit 1
fi
if [ "$version" = "$current" ]; then
  echo "error: package.blood is already at $version; pass the next version" >&2
  exit 1
fi
newest="$(printf '%s\n%s\n' "$current" "$version" | sort -V | tail -n1)"
if [ "$newest" != "$version" ]; then
  echo "error: $version is not newer than current version $current" >&2
  exit 1
fi
if git rev-parse -q --verify "refs/tags/v$version" >/dev/null; then
  echo "error: tag v$version already exists locally" >&2
  exit 1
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

if ! grep -q '^## \[Unreleased\]' CHANGELOG.md; then
  echo "error: CHANGELOG.md has no '## [Unreleased]' section" >&2
  exit 1
fi

date_utc="$(date -u +%F)"
tag="v$version"

if [ "$dry_run" -eq 1 ]; then
  echo "dry run: $current -> $version"
  echo "  update package.blood version to \"$version\""
  echo "  rotate CHANGELOG.md: add '## [$version] - $date_utc' under Unreleased"
  echo "  commit 'chore(release): $tag'"
  echo "  tag $tag and push main + tag (triggers the release workflow)"
  exit 0
fi

sed -i.bak "s/^\([[:space:]]*version:[[:space:]]*\)\"$current\"/\1\"$version\"/" package.blood
rm -f package.blood.bak

awk -v version="$version" -v date="$date_utc" '
  !done && /^## \[Unreleased\]/ {
    print
    print ""
    print "## [" version "] - " date
    done = 1
    next
  }
  { print }
' CHANGELOG.md > CHANGELOG.md.tmp
mv CHANGELOG.md.tmp CHANGELOG.md

sed -i.bak "s|^\[Unreleased\]: .*|[Unreleased]: https://github.com/irfndi/tla-blood/compare/$tag...HEAD|" CHANGELOG.md
rm -f CHANGELOG.md.bak

if ! grep -q "^\[$version\]: " CHANGELOG.md; then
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
  ' CHANGELOG.md > CHANGELOG.md.tmp
  mv CHANGELOG.md.tmp CHANGELOG.md
fi

git add package.blood CHANGELOG.md
git commit -m "chore(release): $tag"
git tag -a "$tag" -m "tla-blood $tag"
git push origin main
git push origin "$tag"

echo "Pushed $tag. The Release workflow will verify the tag, build, test and publish the GitHub release."
