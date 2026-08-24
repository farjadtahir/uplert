#!/usr/bin/env bash
# Shared helpers for flavor-aware flutter run/build scripts.

# Prints the platform (ios, android, macos, ...) for the device `flutter run`
# would target given optional -d in the passed arguments.
detect_flutter_device_platform() {
  local device_id=""
  local args=("$@")
  local i

  for ((i = 0; i < ${#args[@]}; i++)); do
    if [[ "${args[i]}" == "-d" && $((i + 1)) < ${#args[@]} ]]; then
      device_id="${args[i + 1]}"
      break
    fi
  done

  python3 - "$device_id" <<'PY'
import json
import subprocess
import sys

device_id = sys.argv[1] if len(sys.argv) > 1 and sys.argv[1] else None
devices = json.loads(subprocess.check_output(["flutter", "devices", "--machine"], text=True))

if device_id:
    for device in devices:
        if device.get("id") == device_id:
            platform = device.get("targetPlatform") or device.get("platform") or ""
            if platform == "darwin":
                platform = "macos"
            print(platform)
            break
else:
    for device in devices:
        platform = device.get("targetPlatform") or device.get("platform") or ""
        if platform in ("ios", "android", "darwin"):
            if platform == "darwin":
                platform = "macos"
            print(platform)
            break
PY
}

# Android Gradle product flavors require --flavor; iOS uses dart-define only.
flavor_args_for_platform() {
  local flavor="$1"
  shift
  local platform
  platform="$(detect_flutter_device_platform "$@")"

  if [[ "$platform" == "android" ]]; then
    printf '%s\n' "--flavor" "$flavor"
  fi
}
