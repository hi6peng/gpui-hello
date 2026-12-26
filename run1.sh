#!/bin/sh
# 备用入口：走 lavapipe 软件 Vulkan（日常用 run2.sh）
set -e
cargo build

# LD_PRELOAD 预加载 zed-mesa 的运行时库。2026-12-26 真机验证非必需，
# 仅当系统库加载顺序出问题、run2.sh 起不来时用本脚本。
LD_PRELOAD="$HOME/zed-mesa/env/lib/libgcc_s.so.1 $HOME/zed-mesa/env/lib/libstdc++.so.6 $HOME/zed-mesa/env/lib/libvulkan.so.1" \
exec ./run-lavapipe.sh ./target/debug/gpui-hello "$@"
