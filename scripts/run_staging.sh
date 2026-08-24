#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/flavor.sh
source "$(dirname "$0")/lib/flavor.sh"

if [[ "$(detect_flutter_device_platform "$@")" == "android" ]]; then
  exec flutter run \
    --flavor staging \
    --dart-define=APP_FLAVOR=staging \
    --dart-define=USE_MOCK_DATA=true \
    "$@"
fi

exec flutter run \
  --dart-define=APP_FLAVOR=staging \
  --dart-define=USE_MOCK_DATA=true \
  "$@"
