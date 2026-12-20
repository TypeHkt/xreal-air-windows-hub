# XREAL Air Virtual Multi-Screen

**English** | [简体中文](#简体中文)

A fully native, self-contained release package for virtual screens on XREAL Air (1st generation).

## What this is

This is a complete standalone runtime package for XREAL Air (1st generation). All three executables are fully native C++17 and statically compiled: no .NET / CLR, no source code, no debug symbols, and shaders pre-compiled offline to DXBC. The package is distributed as a GitHub Releases ZIP.

## Requirements

- **Glasses**: XREAL Air 1st generation (Nreal Air) — display-only 3DoF, with no camera, SLAM, or 6DoF positional tracking.
- **OS**: Windows 10 / 11 (x64).
- **Runtime**: all binaries are `/MT` statically linked. No Visual C++ redistributable, `d3dcompiler_47.dll`, or .NET Framework is required.
- **External dependency**: install **Parsec Virtual Display Driver (VDD) 0.45.0.0** separately. It is not included in this package.

## Package contents (8 files)

| Path | Description |
|---|---|
| `Launch Virtual Multi-Screen 启动虚拟多屏.cmd` | One-click launcher. It resolves its root through relative paths and opens the layout settings window when double-clicked. |
| `启动配置.ini` | Default layout, zoom, language, and anti-jitter parameters. The UI saves changes automatically. |
| `tools/vrready.ini` | IMU port and axis signs: `port=4242`, `imu-yaw-sign=1`, `imu-pitch-sign=-1`. |
| `src/XrealAir.Vdd/bin/XrealDesk.exe` | Native C++17 virtual-display controller and startup settings app with Chinese/English switching, topology protection, and exit recovery. |
| `src/XrealAir.Render/bin/B1Renderer.exe` | Native D3D11 virtual multi-screen renderer with self-tests and plain-text HLSL stripped; shaders are stored as offline DXBC bytecode. |
| `src/XrealAir.Imu/bin/XrealAir.Imu.exe` | Native C++17 IMU fusion and UDP bridge with 1000 Hz sampling, 100 Hz output, and automatic zero-bias calibration after 3 seconds at rest. |
| `LICENSE.txt` | Closed-source license: free for personal, non-commercial use; decompilation, reverse engineering, and redistribution are prohibited. |
| `README.md` | This document. |

## Getting started

1. Install **Parsec Virtual Display Driver 0.45.0.0** and connect XREAL Air. Extended display mode is recommended.
2. Double-click `Launch Virtual Multi-Screen 启动虚拟多屏.cmd`. Choose the screen count (1–3), arrangement (arc / flat), position, resolution, and anti-jitter settings. The language can be switched between `中文 / English` at the bottom-left.
3. After starting, place the glasses **flat on the desk and let them rest for about 3 seconds** so automatic zero-bias calibration can complete.
4. Hotkeys:
   - **`Home`** or **`Alt + Middle-click`**: recenter and correct yaw drift.
   - **`Alt + Mouse wheel`**: zoom the whole screen band around your line of sight.
   - **`Ctrl + Esc`**: exit safely, restore the original display topology, and terminate the virtual-screen and IMU processes. `Esc` alone remains available to the application.

> Unattended launch: append `--layout single|dual|triple-arc`, `--count 1..3 --shape arc|flat --resolution 1920x1080`, or `--no-window` to the launcher.

## Before you run it

- **The binaries are not code-signed.** Windows SmartScreen may show “Windows protected your PC” on first run. Choose **More info → Run anyway**. This is the expected prompt for unsigned binaries.
- **The physical display stays on by default.** `启动配置.ini` ships with `disable-primary=false`, so the laptop display remains active. If you enable the option to turn off all physical displays, they are switched off while the virtual screens are active and restored on exit.

## Known limitations

- This software supports **3DoF head rotation only**. It does not provide 6DoF positional tracking.
- Without a magnetometer, slow yaw drift is physically unavoidable. Press `Home` or `Alt + Middle-click` to recenter at any time.
- If you also maintain a source repository on GitHub, distribute this package as a Releases ZIP instead of committing binaries into source history.

## License

Free for **personal, non-commercial use**. Decompilation, reverse engineering, and redistribution are prohibited. See `LICENSE.txt` inside the package. The release contains binaries only and does not include source code.

---

## 简体中文

[English](#xreal-air-virtual-multi-screen) | **简体中文**

**XREAL Air 第一代虚拟多屏完整独立运行包，全原生静态编译。**

本包为 XREAL Air 第一代虚拟多屏完整独立运行包，三个可执行程序均为全原生 C++17 静态编译（无 .NET / CLR、无源码、无调试符号、着色器已离线预编译为 DXBC），以 GitHub Releases ZIP 形式分发。

### 1. 适用硬件与环境

- **眼镜**：XREAL Air 第一代（Nreal Air，纯显示 3DoF，无摄像头 / 无 SLAM，不支持 6DoF 位移追踪）。
- **系统**：Windows 10 / 11（x64）。
- **运行库**：所有二进制均为 `/MT` 静态链接，着色器已离线预编译为 DXBC——**免装 Visual C++ 运行库**，也无需 `d3dcompiler_47.dll` 或 .NET Framework。
- **外部依赖**：需自行安装 **Parsec Virtual Display Driver（VDD）0.45.0.0**，本包不包含该驱动。

### 2. 包内文件清单（共 8 个文件）

| 路径 | 说明 |
|---|---|
| `Launch Virtual Multi-Screen 启动虚拟多屏.cmd` | 一键启动入口，相对路径自动定根，双击打开布局设置窗口。 |
| `启动配置.ini` | 虚拟多屏默认布局、缩放、语言与防抖参数，界面修改后自动保存。 |
| `tools/vrready.ini` | IMU 通信端口与轴向符号：`port=4242`、`imu-yaw-sign=1`、`imu-pitch-sign=-1`。 |
| `src/XrealAir.Vdd/bin/XrealDesk.exe` | 全原生 C++17 虚拟屏控制与启动设置器，支持中英文切换、拓扑保护与退出恢复。 |
| `src/XrealAir.Render/bin/B1Renderer.exe` | 全原生 D3D11 虚拟多屏渲染器，已剔除自测与明文 HLSL，使用离线 DXBC 字节码。 |
| `src/XrealAir.Imu/bin/XrealAir.Imu.exe` | 全原生 C++17 IMU 融合与 UDP 桥，1000 Hz 读取、100 Hz 输出、静置 3 秒自动零偏校准。 |
| `LICENSE.txt` | 闭源使用许可：免费个人非商业使用，禁止反编译、逆向分析与再分发。 |
| `README.md` | 本说明文件。 |

### 3. 使用方法

1. 安装 **Parsec Virtual Display Driver 0.45.0.0** 并连接 XREAL Air（建议设为扩展模式）。
2. 双击 `Launch Virtual Multi-Screen 启动虚拟多屏.cmd`，在布局设置窗口选择屏数（1–3）、排列（弧形 / 平面）、位置、分辨率与防抖参数，左下角可切换 `中文 / English`。
3. 点击启动后，请将眼镜**平放桌面静置约 3 秒**完成自动零偏校准。
4. 常用热键：
   - **`Home`** 或 **`Alt + 鼠标中键`**：重中心并修正 yaw 漂移。
   - **`Alt + 鼠标滚轮`**：以视线中心缩放整条屏幕带。
   - **`Ctrl + Esc`**：安全退出、恢复原有显示拓扑并回收虚拟屏 / IMU 进程；单独按 `Esc` 保留给应用。

> 命令行无人值守启动示例：在启动器后附加 `--layout single|dual|triple-arc`、`--count 1..3 --shape arc|flat --resolution 1920x1080` 或 `--no-window`。

### 4. 运行前须知

- **三个可执行文件均未做代码签名。** 首次运行 Windows SmartScreen 可能提示“Windows 已保护你的电脑”，请点 **更多信息 → 仍要运行**。这是未签名程序的正常提示。
- **默认不关闭实体主屏。** `启动配置.ini` 随包默认 `disable-primary=false`，笔记本屏幕保持点亮。若在界面中勾选“关闭全部实体屏”，虚拟屏运行期间会关闭所有物理屏，退出时自动恢复。

### 5. 已知说明

- 本软件仅适用于 **3DoF 头部转动追踪**，不包含 6DoF 位移追踪。
- 无磁力计硬件条件下 yaw 缓慢漂移属物理特性，可随时按 `Home` 或 `Alt + 鼠标中键` 归零。
- 如同时在普通 Git 仓库中维护项目，请以 Releases ZIP 形式分发运行包，避免直接将二进制混入源码历史。

### 6. 版权与许可

**免费供个人非商业使用，禁止反编译、逆向分析或再分发。** 详见包内 `LICENSE.txt`。本软件仅以二进制形式发布，不包含源码.
