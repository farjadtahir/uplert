#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
flutter build appbundle \
  --flavor production \
  --dart-define=APP_FLAVOR=production \
  --dart-define=USE_MOCK_DATA=false \
  "$@"
