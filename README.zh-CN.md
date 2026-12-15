# XREAL Air Windows Hub

[English](README.md) | **简体中文**

**专为 XREAL Air（一代）打造的 Nebula for Windows 替代方案。**

XREAL 的 Nebula for Windows 在 beta 阶段被取消，Air 用户在 Windows 上只剩普通的镜像显示。本项目把空间体验带回来——专为初代 XREAL Air（也曾以 Nreal Air 名义销售）设计，不面向 Air 2 / One 系列。

> 状态：开发中。代码正在准备首次公开发布。

## 功能

- **三联虚拟屏**——三块带头追踪的虚拟显示器环绕在你周围，转头时屏幕稳稳停在空间里。
- **VR 视频播放，360° 环视**——观看 360° VR 视频，用头追踪自然环视。
- **专为 Air 一代**——使用 Air 的 IMU 做 3DoF 头追踪；不需要摄像头，不需要额外硬件。

## 为什么做

Nebula for Windows 在走出 beta 前被取消。Beta 版 GPU 占用非常高、不稳定，还有明显的画面撕裂——很难当日常空间桌面用。本项目是专注初代 XREAL Air 的轻量替代：三联虚拟屏和 360° VR 播放，流畅运行、不压榨 GPU。

本项目只做一个组合——三联虚拟屏 + 完整 360° VR 播放，专为 Windows 上的初代 XREAL Air 打造——而不是支持很多种眼镜。

## 性能

在 AMD Radeon 780M 集成显卡上实测：

- **8K VR 播放**：GPU 3D 占用从 80% 降到 **40%**
- **三联虚拟屏**（3 × 1920×1080）：GPU 3D 占用 **20% 以内**

画面流畅，没有撕裂。

![设置界面](assets/settings.png)
*启动设置：布局、弧形排列、防抖静止锁定与校准说明——全部可调，默认值开箱可用。*
![运行时占用](assets/performance.png)
*三联虚拟屏运行时（Radeon 780M 集显）：GPU 3D 占用仅 14%，CPU 6%。3-4-5 为三联虚拟屏，2 号为眼镜，1 号为实体主屏。*

## 硬件要求

- XREAL Air（一代，即 Nreal Air）
- Windows 10/11（64 位）
- 支持 DisplayPort Alt Mode 视频输出的 USB-C 接口

## 路线图

- [ ] 首次公开发布
- [ ] 安装指南和截图
- [ ] 屏幕大小、距离、曲率等配置选项

## 许可证

待定。
