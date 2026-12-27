# gpui-hello

一个最小的 Rust + GPUI 桌面界面示例，用来验证 [gpui-kit](https://crates.io/crates/gpui-kit) 在目标环境下能否正常打开窗口和渲染组件。

程序启动后打开一个窗口，居中显示 “Hello, World!” 标签和一个 “Click me” 按钮；点击按钮会在终端打印 `Clicked!`。窗口打开失败时，错误链会打印到标准错误输出。

## 依赖

- Rust（edition 2024）
- gpui-kit 1.0.0

依赖版本已由 `Cargo.lock` 锁定。

## 运行

在有可用 Vulkan 驱动的常规环境下：

```sh
cargo run
```

### 飞腾 D3000M + ftg340（lavapipe 软件 Vulkan）

目标环境缺少可用的原生 Vulkan 驱动，因此通过 Mesa lavapipe 软件 Vulkan 启动。脚本假设 lavapipe 环境位于 `$HOME/zed-mesa/env`。

#### zed-mesa 环境来源

`~/zed-mesa/env` 不是本项目自带的，而是复用此前为 Zed 编辑器建的 conda 环境。Zed 的 GPUI/wgpu 在 Linux 上只走 Vulkan 后端，而 FTG340 的硬件 Vulkan 驱动存在缺陷（GPU Hang、`vulkaninfo` 段错误）；系统自带 Mesa 20.0.8 的 ICD 目录下只有 `radeon_icd.aarch64.json`，没有 lavapipe。因此用 micromamba 从 conda-forge 安装 mesalib 提供软件 Vulkan：

```sh
micromamba create -y -p ~/zed-mesa/env -c conda-forge mesalib libgcc-ng
```

当前环境关键版本：mesalib 26.3.1（lavapipe ICD `lvp_icd.aarch64.json`，Vulkan API 1.3.289）、vulkan-loader 1.4.313、libgcc/libstdc++ 16.2.0、LLVM 23.1.6。`libgcc-ng` 提供 Zed 需要的 `GCC_14.0` 符号（系统 libgcc 太旧）；本项目的 `run1.sh` 预加载的 `libgcc_s.so.1`/`libstdc++.so.6`/`libvulkan.so.1` 也来自这里。重建环境时执行上面一条命令即可，版本随 conda-forge 当前包变化。

启动前先跑只读环境检查，逐项确认架构、cargo、ICD 文件和运行时库：

```sh
./check-env.sh
```

日常启动用 run2.sh：

```sh
# cargo run，aarch64 目标会通过 .cargo/config.toml 配置的
# runner（run-lavapipe.sh）自动带上 lavapipe 环境变量
./run2.sh
```

`run1.sh` 保留作备用：先构建，再用 LD_PRELOAD 预加载 zed-mesa 的
libgcc_s/libstdc++/libvulkan 直接运行调试二进制。2026-12-26 在 D3000M
真机验证 run1/run2 均可运行，说明 LD_PRELOAD 不是必需的；只有当系统库
加载顺序出问题、run2 起不来时才需要它。

`run-lavapipe.sh` 也可以单独用作包装脚本，给任意命令设置 lavapipe 所需的
`VK_ICD_FILENAMES`、`VK_DRIVER_FILES`、`MESA_VK_WSI_PRESENT_MODE` 和
`LD_LIBRARY_PATH` 环境变量：

```sh
./run-lavapipe.sh <command> [args...]
```

### 常见失败点

- `check-env.sh` 报 ICD/库缺失：`$HOME/zed-mesa/env` 不存在或不完整，按上文「zed-mesa 环境来源」的 micromamba 命令重建。
- 窗口打不开且无图形会话：确认在桌面会话里运行，`DISPLAY` 或 `WAYLAND_DISPLAY` 已设置。
- 不确定 lavapipe 是否被选中：`./run-lavapipe.sh vulkaninfo --summary` 看 deviceName 是否为 llvmpipe（待真机确认输出）。
- `run2.sh` 起不来但怀疑是系统库版本/加载顺序问题：试备用入口 `./run1.sh`（带 LD_PRELOAD）。

## 项目结构

```
.
├── .cargo/config.toml   # aarch64 目标的 lavapipe runner 配置
├── Cargo.toml
├── Cargo.lock
├── check-env.sh         # lavapipe 环境只读检查
├── run-lavapipe.sh      # lavapipe 环境包装脚本
├── run1.sh              # 备用：构建后带 LD_PRELOAD 直接运行
├── run2.sh              # cargo run 启动
└── src/main.rs          # 程序入口与 HelloWorld 视图
```
