#!/usr/bin/env bash
# Prints the next release version and the tag that publishes it, computed by svu
# from the Conventional Commits since the last release tag:
#
#   version=v0.2.0
#   tag=v0.2.0-alpha
#
# The tag suffix sets the channel of CurseForge and Wago (BigWigs Packager reads
# "alpha" or "beta" in the tag name), see CONTRIBUTING.md (Releases):
#
#   v0.1.0 to v0.4.0   alpha    vX.Y.Z-alpha
#   v0.5.0 to v0.12.0  beta     vX.Y.Z-beta
#   v1.0.0 and later   release  vX.Y.Z
#
# Used by the release check (pull request to main) and by the release workflow
# (merge into main): both get the same answer from the same commits.
#
# Requires svu (https://github.com/caarlos0/svu) and the full git history with
# its tags (actions/checkout with fetch-depth: 0).
set -euo pipefail

# --v0: a breaking change stays a minor version while the version is 0.x.
# --tag.mode current: only the tags reachable from HEAD (the releases of main).
version="$(svu next --v0 --tag.mode current)"

if [[ ! "$version" =~ ^v([0-9]+)\.([0-9]+)\.([0-9]+)$ ]]; then
  echo "Unexpected version from svu: $version" >&2
  exit 1
fi
major="${BASH_REMATCH[1]}"
minor="${BASH_REMATCH[2]}"

if ((major >= 1)); then
  tag="$version"
elif ((minor <= 4)); then
  tag="$version-alpha"
else
  tag="$version-beta"
fi

echo "version=$version"
echo "tag=$tag"
