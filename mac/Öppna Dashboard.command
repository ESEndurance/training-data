#!/bin/bash
# Startar dashboarden lokalt på http://localhost:8750 och öppnar webbläsaren.
source "$(dirname "$0")/_common.sh"
echo "ES Endurance Dashboard: http://localhost:8750/training-dashboard.html"
echo "Låt det här fönstret vara öppet medan du använder dashboarden. Stäng med Ctrl+C."
( sleep 2; open "http://localhost:8750/training-dashboard.html" ) &
/usr/bin/ruby -run -e httpd min_lopar_app -p 8750 -b 127.0.0.1
