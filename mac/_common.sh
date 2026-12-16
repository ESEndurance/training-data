#!/bin/bash
# Gemensamt för Mac-skripten: gå till projektmappen och hitta Python 3.12+ i .venv.
cd "$(dirname "$0")/.." || exit 1
export PYTHONUTF8=1
VENV_PY=".venv/bin/python"

find_python() {
  for p in python3.14 python3.13 python3.12 \
           /Library/Frameworks/Python.framework/Versions/3.14/bin/python3.14 \
           /Library/Frameworks/Python.framework/Versions/3.13/bin/python3.13 \
           /Library/Frameworks/Python.framework/Versions/3.12/bin/python3.12 \
           /opt/homebrew/bin/python3 /usr/local/bin/python3; do
    if command -v "$p" >/dev/null 2>&1 && "$p" -c 'import sys; sys.exit(0 if sys.version_info >= (3,12) else 1)' 2>/dev/null; then
      command -v "$p"; return 0
    fi
  done
  return 1
}

need_venv() {
  if [ ! -x "$VENV_PY" ]; then
    echo "Garmin-synken är inte installerad på den här Macen än."
    echo "Dubbelklicka först på 'mac/1 Installera.command'."
    pause_and_exit 1
  fi
}

pause_and_exit() {
  echo
  read -r -p "Tryck Enter för att stänga fönstret ... " _
  exit "${1:-0}"
}
