#!/bin/sh
# 走 lavapipe 软件 Vulkan
set -e
cargo build

VK_ICD_FILENAMES=$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json \
VK_DRIVER_FILES=$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json \
MESA_VK_WSI_PRESENT_MODE=immediate \
LD_PRELOAD="$HOME/zed-mesa/env/lib/libgcc_s.so.1 $HOME/zed-mesa/env/lib/libstdc++.so.6 $HOME/zed-mesa/env/lib/libvulkan.so.1" \
exec ./target/debug/gpui-hello "$@"
