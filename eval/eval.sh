#!/usr/bin/env bash
set -euo pipefail
msg="$(python3 - <<'PY'
from app import get_message
print(get_message())
PY
)"
if [ "$msg" = "hello from hive cloud" ]; then
  echo "score: 1.0"
else
  echo "score: 0.0"
fi
