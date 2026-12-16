#!/usr/bin/env bash
set -euo pipefail

echo "[precheck] Running S.A.F.E.H.O.O.D. repository gate..."

# Block forbidden files in staging area
STAGED=$(git diff --cached --name-only || true)
if echo "$STAGED" | grep -E '(\.env($|\.)|\.sqlite$|\.db$|:Zone\.Identifier$|\.pem$|\.key$)' >/dev/null; then
  echo "ERROR: Forbidden secret, database, or Zone.Identifier file staged."
  exit 1
fi

# Validate context.xml
.venv/bin/python -c "import xml.etree.ElementTree as ET; ET.parse('context.xml'); print('[precheck] context.xml valid XML')"

# Validate .zenodo.json
.venv/bin/python -c "import json; json.load(open('.zenodo.json', encoding='utf-8')); print('[precheck] .zenodo.json valid JSON')"

echo "[precheck] ALL GATES PASSED"
