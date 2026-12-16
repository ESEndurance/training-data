#!/bin/bash
# Engångsinstallation: skapar en egen Python-miljö (.venv) och installerar Garmin-biblioteket.
source "$(dirname "$0")/_common.sh"
echo "============================================================"
echo "  ES Endurance – installera Garmin-synken på Macen"
echo "============================================================"
PY=$(find_python)
if [ -z "$PY" ]; then
  echo
  echo "Python 3.12 eller nyare saknas."
  echo "1. Gå till https://www.python.org/downloads/macos/"
  echo "2. Ladda ner och installera den senaste 'macOS 64-bit universal2 installer'."
  echo "3. Dubbelklicka sedan på den här filen igen."
  pause_and_exit 1
fi
echo "Använder $PY ($("$PY" --version))"
"$PY" -m venv .venv || pause_and_exit 1
.venv/bin/python -m pip install --upgrade pip --quiet || pause_and_exit 1
.venv/bin/python -m pip install -r requirements.txt || pause_and_exit 1
echo
echo "Klart. Nästa steg:"
echo "  2 Spara Supabase-nyckel.command  (en gång)"
echo "  3 Logga in på Garmin.command     (en gång, och om Garmin någon gång spärrar inloggningen)"
pause_and_exit 0
