#!/bin/bash
# Kör synken på Macen (de senaste 3 dagarna). Molnsynken i GitHub sköter detta
# annars automatiskt två gånger per dygn.
source "$(dirname "$0")/_common.sh"
need_venv
"$VENV_PY" garmin_sync.py sync --days "${1:-3}"
pause_and_exit $?
