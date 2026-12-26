#!/bin/sh
# gpui-hello lavapipe 环境只读检查：逐项输出通过/缺失，不修改任何配置
ENV_DIR="${ZED_MESA_ENV:-$HOME/zed-mesa/env}"
ICD="$ENV_DIR/share/vulkan/icd.d/lvp_icd.aarch64.json"
fail=0
check() { if eval "$2"; then echo "✓ $1"; else echo "✗ $1"; fail=1; fi; }
check "架构 aarch64 ($(uname -m))" '[ "$(uname -m)" = aarch64 ]'
check "cargo 可用" 'command -v cargo >/dev/null'
check "lavapipe 环境目录 $ENV_DIR" '[ -d "$ENV_DIR" ]'
check "ICD 文件 $ICD" '[ -f "$ICD" ]'
for lib in libgcc_s.so.1 libstdc++.so.6 libvulkan.so.1; do
  check "库 $ENV_DIR/lib/$lib" '[ -f "$ENV_DIR/lib/'"$lib"'" ]'
done
check "图形会话 (DISPLAY=$DISPLAY WAYLAND_DISPLAY=$WAYLAND_DISPLAY)" '[ -n "$DISPLAY" ] || [ -n "$WAYLAND_DISPLAY" ]'
if [ "$fail" -eq 0 ]; then echo "环境就绪，可运行 ./run2.sh 或 ./run1.sh"; else echo "有缺失项，补齐后再运行"; fi
exit "$fail"
