#!/bin/sh
# 走 lavapipe 软件 Vulkan
set -e
cargo build

# LD_PRELOAD 预加载 zed-mesa 的运行时库（原因待真机确认后补注）
LD_PRELOAD="$HOME/zed-mesa/env/lib/libgcc_s.so.1 $HOME/zed-mesa/env/lib/libstdc++.so.6 $HOME/zed-mesa/env/lib/libvulkan.so.1" \
exec ./run-lavapipe.sh ./target/debug/gpui-hello "$@"
