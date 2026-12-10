#!/usr/bin/env bash
# Builds the resident app and the municipal CRM for the web, then starts the
# demo server that keeps them in sync. Run from the project folder:
#   tool/demo.sh            (phones on the same Wi-Fi can connect)
#   tool/demo.sh --local    (this computer only)
# Every build of the app and the CRM looks for this server on port 8091.
set -euo pipefail
cd "$(dirname "$0")/.."

flutter pub get
flutter build web --release -t lib/main.dart --base-href /app/ -o build/demo/app
flutter build web --release -t lib/main_crm.dart --base-href /crm/ -o build/demo/crm
# Open the app and the CRM in the browser once the server is up.
if command -v open >/dev/null 2>&1; then
  (sleep 4; open "http://localhost:8091/crm/"; open "http://localhost:8091/app/") &
fi
dart run tool/demo_server.dart "$@"
