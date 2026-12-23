#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
for d in modules/*/; do
  f="${d}README.md"
  [[ -f "$f" ]] || printf '# %s\n\n<!-- BEGIN_TF_DOCS -->\n<!-- END_TF_DOCS -->\n' "$(basename "$d")" > "$f"
  terraform-docs markdown table --show inputs,outputs --output-file README.md "$d" > /dev/null
done
