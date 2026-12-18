#!/bin/sh
# 在飞腾 D3000M + ftg340 环境下通过 lavapipe 软件 Vulkan 启动程序
export VK_ICD_FILENAMES="$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json"
export VK_DRIVER_FILES="$HOME/zed-mesa/env/share/vulkan/icd.d/lvp_icd.aarch64.json"
export MESA_VK_WSI_PRESENT_MODE=immediate
export LD_LIBRARY_PATH="$HOME/zed-mesa/env/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec "$@"
