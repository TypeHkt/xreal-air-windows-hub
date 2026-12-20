# XREAL Air 虚拟多屏（全原生加固独立发布包）

本包为 **XREAL Air 第一代** 虚拟多屏完整独立运行包，全部三个可执行程序均采用 **全原生 C++17 静态编译**（无 .NET / CLR、无源码、无调试符号、着色器已离线预编译为 DXBC），可直接打包为 GitHub Releases ZIP 分发使用。

## 1. 适用硬件与环境

- **眼镜**：XREAL Air 第一代（Nreal Air，纯显示 3DoF，无摄像头/无 SLAM，不支持 6DoF 位移追踪）。
- **系统**：Windows 10 / 11（x64）。
- **运行库**：本包所有二进制均为 **`/MT` 静态链接**，且着色器已离线预编译为 DXBC——**免装 Visual C++ 运行库**，也无需 `d3dcompiler_47.dll` 或 .NET Framework。
- **外部依赖**：仅需自行安装 **Parsec Virtual Display Driver（VDD）0.45.0.0**（本包不包含该驱动）。

## 2. 包内文件清单（共 8 个文件）

| 路径 | 说明 |
|---|---|
| `Launch Virtual Multi-Screen 启动虚拟多屏.cmd` | 一键启动入口（纯 ASCII，相对路径自动定根，双击打开布局设置窗） |
| `启动配置.ini` | 虚拟多屏默认布局、缩放、语言与防抖参数（运行后按界面选择自动保存） |
| `tools/vrready.ini` | IMU 通信端口与轴向符号（`port=4242`、`imu-yaw-sign=1`、`imu-pitch-sign=-1`） |
| `src/XrealAir.Vdd/bin/XrealDesk.exe` | 全原生 C++17 虚拟屏控制与启动设置器（Win32/ComCtl32 v6、中英文切换、拓扑保护与退出恢复） |
| `src/XrealAir.Render/bin/B1Renderer.exe` | 全原生 D3D11 虚拟多屏渲染器（已剔除自测与明文 HLSL，离线 DXBC 字节码） |
| `src/XrealAir.Imu/bin/XrealAir.Imu.exe` | 全原生 C++17 IMU 融合与 UDP 桥（1000 Hz 读取、100 Hz 输出、3 秒静置自动零偏校准） |
| `LICENSE.txt` | 闭源使用许可（免费个人非商业使用，禁止反编译、逆向分析与再分发） |
| `README.md` | 本说明文件 |

## 3. 使用方法

1. 安装 **Parsec Virtual Display Driver 0.45.0.0** 并连接 XREAL Air（建议设为扩展模式）。
2. 双击 `Launch Virtual Multi-Screen 启动虚拟多屏.cmd`，在布局设置窗口选择屏数（1–3）、排列（弧形/平面）、位置、分辨率与防抖参数（左下角可即时切换 `中文 / English`）。
3. 点击启动后，请将眼镜**平放桌面静置约 3 秒**完成自动零偏校准。
4. 常用热键：
   - **`Home`** 或 **`Alt + 鼠标中键`**：重中心（消除无磁力计带来的 yaw 漂移）
   - **`Alt + 鼠标滚轮`**：以视线中心缩放整条屏幕带
   - **`Ctrl + Esc`**：安全退出并自动恢复原有显示拓扑与回收虚拟屏 / IMU 进程（单独按 `Esc` 保留给应用）

> 命令行无人值守启动示例：在 `Launch Virtual Multi-Screen 启动虚拟多屏.cmd` 后附加 `--layout single|dual|triple-arc`、`--count 1..3 --shape arc|flat --resolution 1920x1080` 或 `--no-window`。

## 4. 运行前须知

- **三个可执行文件均未做代码签名。** 首次运行 Windows SmartScreen 可能提示“Windows 已保护你的电脑”，请点 **更多信息 → 仍要运行**。这是未签名程序的正常提示。
- **默认不关闭实体主屏。** `启动配置.ini` 随包默认 `disable-primary=false`，笔记本屏幕保持点亮。若在界面中勾选“开启虚拟屏后关闭全部实体屏”，虚拟屏运行期间会关闭所有物理屏，退出时自动恢复。

## 5. 已知说明

- 本软件仅适用于 **3DoF 头部转动追踪**，不包含 6DoF 位移追踪。
- 无磁力计硬件条件下 yaw 缓慢漂移属物理特性，可随时按 `Home` 或 `Alt + 鼠标中键` 归零。
- 如同时在普通 Git 仓库中维护项目，请以 Releases ZIP 形式分发运行包，避免直接将二进制混入源码历史。

## 6. 版权与许可

详见 [LICENSE.txt](./LICENSE.txt)。本软件仅以二进制形式发布，不包含源码。免费供个人非商业使用，禁止反编译、逆向分析或再分发。
