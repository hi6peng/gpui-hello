#!/bin/sh
# 在飞腾 D3000M + ftg340 环境下通过 lavapipe 软件 Vulkan 启动程序
if [ $# -eq 0 ]; then
  echo "用法: $0 <command> [args...]" >&2
  exit 2
fi
export VK_ICD_FILENAMES="$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json"
export VK_DRIVER_FILES="$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json"
export MESA_VK_WSI_PRESENT_MODE=immediate
export LD_LIBRARY_PATH="$HOME/zed-mesa/env/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec "$@"
