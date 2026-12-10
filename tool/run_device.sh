#!/usr/bin/env bash
# Runs the resident app on a connected phone/iPad/simulator, already pointed
# at the demo server on this computer, so it syncs with the CRM every time.
#   tool/run_device.sh [flutter run arguments, e.g. -d <device id>]
# Start the server first (tool/demo.sh) on the same Wi-Fi.
set -euo pipefail
cd "$(dirname "$0")/.."
ip="$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null || hostname -I 2>/dev/null | awk '{print $1}')"
if [ -z "${ip}" ]; then echo "Could not find this computer's Wi-Fi address."; exit 1; fi
echo "Syncing with the demo server at http://${ip}:8091"
exec flutter run --dart-define=DEMO_SERVER="http://${ip}:8091" "$@"
