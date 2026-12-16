#!/bin/bash
# Loggar in på Garmin (med tvåstegskod om det behövs) och laddar upp inloggningen
# till Supabase, där molnsynken i GitHub hämtar den vid nästa körning.
source "$(dirname "$0")/_common.sh"
need_venv
"$VENV_PY" garmin_sync.py login
pause_and_exit $?
