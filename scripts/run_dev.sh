#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter run --flavor dev --dart-define=APP_FLAVOR=dev --dart-define=USE_MOCK_DATA=true "$@"
