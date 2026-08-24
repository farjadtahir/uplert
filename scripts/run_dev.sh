#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
# shellcheck source=lib/flavor.sh
source "$(dirname "$0")/lib/flavor.sh"

if [[ "$(detect_flutter_device_platform "$@")" == "android" ]]; then
  exec flutter run \
    --flavor dev \
    --dart-define=APP_FLAVOR=dev \
    --dart-define=USE_MOCK_DATA=true \
    "$@"
fi

exec flutter run \
  --dart-define=APP_FLAVOR=dev \
  --dart-define=USE_MOCK_DATA=true \
  "$@"
