#!/bin/bash
# Apply the Nearbo Recovery patches. Run from the top of a synced twrp-14.1 tree
# (bootable/recovery at 426b747, system/vold at 8e2fb25, device tree at glebn2 148d181).
set -e
DIR=$(dirname "$(readlink -f "$0")")/patches
for pair in bootable/recovery:bootable_recovery system/vold:system_vold device/balmuda/A101BM:device_balmuda_A101BM; do
  repo_dir=${pair%%:*}
  for p in "$DIR/${pair##*:}"/*.patch; do
    git -C "$repo_dir" apply --binary --whitespace=nowarn "$p"
    echo "applied: $repo_dir $(basename "$p")"
  done
done
