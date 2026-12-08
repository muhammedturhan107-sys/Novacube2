#!/usr/bin/env bash
set -euo pipefail

if [[ ! -f build/envsetup.sh ]]; then
  echo "ERROR: Run this script from the root of a synced AOSP checkout." >&2
  exit 2
fi

if [[ "$(uname -m)" != "x86_64" ]]; then
  echo "ERROR: AOSP host must be x86_64 Linux for this build workflow." >&2
  exit 2
fi

available_gb="$(df -Pk . | awk 'NR==2 {printf "%d", $4/1024/1024}')"
if (( available_gb < 250 )); then
  echo "WARNING: Less than 250 GiB free in the AOSP workspace. A full build may fail." >&2
fi

source build/envsetup.sh
lunch sdk_phone64_x86_64-userdebug
m -j"$(nproc)"

echo "Build command completed. Verify output artifacts before attempting to boot an emulator."
