#!/usr/bin/env bash
# Tags each Go module from the conventional commits that touched it since its last <dir>/vX.Y.Z tag.
# DRY_RUN=1 prints the tags instead of creating releases.
set -euo pipefail

status=0
for mod in $(git ls-files '*go.mod' | grep -v /examples/ | xargs -n1 dirname | grep -vx .); do
  last=$(git tag -l "$mod/v*" --sort=-v:refname | head -1)
  if [ -z "$last" ]; then
    echo "$mod: no $mod/v* tag yet, skipping"
    continue
  fi

  subjects=$(git log --format=%s "$last..HEAD" -- "$mod")
  bodies=$(git log --format=%b "$last..HEAD" -- "$mod")
  IFS=. read -r major minor patch <<<"${last#"$mod"/v}"

  if grep -qE '^[a-z]+(\([^)]*\))?!:' <<<"$subjects" || grep -q '^BREAKING[ -]CHANGE' <<<"$bodies"; then
    if [ "$major" -gt 0 ]; then
      echo "::error::$mod has a breaking change, it needs a /v$((major + 1)) module path and a manual tag"
      status=1
      continue
    fi
    minor=$((minor + 1)) patch=0
  elif grep -qE '^feat(\([^)]*\))?:' <<<"$subjects"; then
    minor=$((minor + 1)) patch=0
  elif grep -qE '^(fix|perf)(\([^)]*\))?:' <<<"$subjects"; then
    patch=$((patch + 1))
  else
    echo "$mod: nothing to release since $last"
    continue
  fi

  tag="$mod/v$major.$minor.$patch"
  echo "$mod: $last -> $tag"
  if [ -z "${DRY_RUN:-}" ]; then
    gh release create "$tag" --target "$(git rev-parse HEAD)" --title "$tag" --latest=false \
      --notes "$(git log --format='- %s (%h)' "$last..HEAD" -- "$mod")"
  fi
done
exit "$status"
