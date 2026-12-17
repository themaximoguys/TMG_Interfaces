#!/usr/bin/env bash
# Developer bootstrap for a fresh clone. Offline: never contacts Maximo.
#
#   tools/bootstrap.sh        check every collection and catalog file is valid JSON,
#                             report whether Newman (CLI runner) is installed
#
# Needs Python 3 only. Newman is optional (npm install -g newman).
set -euo pipefail
cd "$(dirname "$0")/.."

step() { printf '\n== %s\n' "$1"; }

step "Python 3"
python3 --version

step "Collections and catalog are valid JSON"
bad=0; n=0
while IFS= read -r -d '' f; do
  n=$((n + 1))
  python3 -m json.tool "$f" > /dev/null 2>&1 || { echo "INVALID  $f"; bad=$((bad + 1)); }
done < <(find postman-* maximo-api-catalog.json -name '*.json' -print0)
echo "$n files checked, $bad invalid"
[ "$bad" -eq 0 ]

step "Newman (optional, for running collections from the CLI)"
if command -v newman > /dev/null 2>&1; then newman --version; else echo "not installed: npm install -g newman"; fi

cat <<'MSG'

Bootstrap OK.
Next:
  1. Import postman-mas9-oslc/ or postman-mas9-rest/ into Postman (File > Import).
  2. Create a Postman environment with your own host and API key (never commit it).
  3. See README.md for Newman runs.
MSG
