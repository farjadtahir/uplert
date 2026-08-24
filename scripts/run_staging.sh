#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter run --flavor staging --dart-define=APP_FLAVOR=staging --dart-define=USE_MOCK_DATA=true "$@"
