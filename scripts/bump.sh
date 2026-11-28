#!/bin/bash
# Points every cask at the latest GitHub release of its app: version + sha256.
# Runs daily in GitHub Actions and can be run locally right after a release.
#
#   scripts/bump.sh            # check all casks
#   scripts/bump.sh vaulto-island
set -euo pipefail
cd "$(dirname "$0")/.."

# cask → "GitHub repo|release asset" (VERSION is substituted). Works with macOS bash 3.2.
source_of() {
  case "$1" in
    vaulto-island) echo "dirusanov/vaulto-island|Vaulto-Island-VERSION.zip" ;;
    vaulto-note) echo "dirusanov/vaulto-note-mac|Vaulto-Note-VERSION.dmg" ;;
    *) echo "unknown cask: $1" >&2; exit 1 ;;
  esac
}

changed=()
casks=("$@")
[ ${#casks[@]} -gt 0 ] || casks=(vaulto-island vaulto-note)
for cask in "${casks[@]}"; do
  src=$(source_of "$cask"); repo=${src%%|*}; pattern=${src#*|}
  file="Casks/$cask.rb"
  current=$(sed -nE 's/^  version "([^"]+)"/\1/p' "$file")
  latest=$(curl -fsSL "https://api.github.com/repos/$repo/releases/latest" \
    | sed -nE 's/.*"tag_name": *"v?([^"]+)".*/\1/p' | head -1)
  [ -n "$latest" ] || { echo "$cask: no release found" >&2; exit 1; }
  if [ "$current" = "$latest" ]; then
    echo "$cask: $current is current"
    continue
  fi
  asset="${pattern//VERSION/$latest}"
  sha=$(curl -fsSL "https://github.com/$repo/releases/download/v$latest/$asset" | shasum -a 256 | cut -c1-64)
  sed -i.bak -E "s/^  version \".*\"/  version \"$latest\"/; s/^  sha256 \".*\"/  sha256 \"$sha\"/" "$file"
  rm -f "$file.bak"
  echo "$cask: $current → $latest"
  changed+=("$cask $latest")
done

if [ ${#changed[@]} -gt 0 ] && [ "${COMMIT:-0}" = 1 ]; then
  git add Casks
  git commit -q -m "Update ${changed[*]}"
  git push -q
fi
