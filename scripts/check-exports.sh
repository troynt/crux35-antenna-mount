#!/usr/bin/env bash
# Rebuild every tracked .sc design with solidcraft-cli and check that the
# committed .step and .stl next to it match a fresh export byte for byte.
#
#   scripts/check-exports.sh            # check, exit 1 if anything is out of sync
#   scripts/check-exports.sh --update   # rewrite the exports that differ
#
# SOLIDCRAFT_CLI overrides the CLI to run (default: solidcraft-cli on PATH).
set -euo pipefail

cli="${SOLIDCRAFT_CLI:-solidcraft-cli}"
update=false
case "${1:-}" in
  "") ;;
  --update) update=true ;;
  *) echo "usage: $0 [--update]" >&2; exit 2 ;;
esac

root="$(git rev-parse --show-toplevel)"
cd "$root"
version="$("$cli" --version)"
echo "Using $version"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

git ls-files -z -- '*.sc' > "$tmp/designs"
if [[ ! -s "$tmp/designs" ]]; then
  echo "no .sc designs found" >&2
  exit 1
fi

status=0
while IFS= read -r -d '' sc; do
  base="${sc%.sc}"
  name="$(basename "$base")"
  out="$tmp/$(dirname "$sc")"
  mkdir -p "$out"
  # The STEP product name and STL header come from the output file name, so
  # export under the same name as the committed files.
  "$cli" run --in "$sc" --out "$out/$name.step" --out "$out/$name.stl" --quiet

  for ext in step stl; do
    file="$base.$ext"
    if [[ -f "$file" ]] && cmp -s "$out/$name.$ext" "$file"; then
      echo "ok       $file"
    elif $update; then
      cp "$out/$name.$ext" "$file"
      echo "updated  $file"
    else
      echo "::error file=$file::$file is out of sync with $sc (run scripts/check-exports.sh --update)"
      status=1
    fi
  done
done < "$tmp/designs"

exit "$status"
