#!/bin/bash
# Sparar Supabase service_role-nyckeln lokalt i token/supabase.json (finns aldrig i git).
source "$(dirname "$0")/_common.sh"
need_venv
"$VENV_PY" garmin_sync.py setkey
pause_and_exit $?
