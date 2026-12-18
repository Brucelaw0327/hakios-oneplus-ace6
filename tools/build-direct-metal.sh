#!/usr/bin/env bash
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
entry=$root/hackios-xnu-kernel/devices/ace6/gpu/direct-metal/build.sh
if [[ ! -f "$entry" || ! -f "$root/hackios-xnu-userland/tools/build-metal.sh" || ! -f "$root/TrollStore/build_k90.sh" ]]; then
    echo 'Initialize the three component submodules with git submodule update --init --recursive.' >&2
    exit 1
fi
export DIRECT_BUILD=${DIRECT_BUILD:-"$root/out/direct-metal-build"}
exec bash "$entry" "$@"
