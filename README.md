# XREAL Air Windows Hub

**English** | [简体中文](README.zh-CN.md)

**A Nebula for Windows replacement, built specifically for XREAL Air (1st generation).**

XREAL cancelled Nebula for Windows before it ever left beta, leaving Air owners on Windows with a plain mirrored display. This project brings back the spatial experience — designed for the original XREAL Air (also sold as Nreal Air), not for Air 2 / One series glasses.

> Status: work in progress. Code is being prepared for the first public release.

## Features

- **Triple virtual screens** — three head-tracked virtual monitors arranged around you, held still in space while you turn your head.
- **VR video playback with 360° look-around** — watch 360° VR video and look around naturally with head tracking.
- **Built for Air (1st gen)** — uses the Air's IMU for 3DoF head tracking; no camera required, no extra hardware.

## Why

Nebula for Windows was cancelled before leaving beta. The beta build is heavy on the GPU, unstable, and suffers from visible screen tearing — hard to use as a daily spatial desktop. This project is a lightweight replacement focused on the original XREAL Air: triple virtual screens and 360° VR playback that run smoothly without hammering the GPU.

This project focuses on one combination — triple virtual screens and full 360° VR playback, built specifically for the original XREAL Air on Windows — rather than supporting many different glasses.

## Performance

Measured on an AMD Radeon 780M integrated GPU:

- **8K VR playback**: GPU 3D utilization down from 80% to **40%**
- **Triple virtual screens** (3 × 1920×1080): GPU 3D utilization **under 20%**

Playback is smooth with no screen tearing.

![Settings](assets/settings-en.png)
*Startup settings: layout, arc arrangement, anti-jitter still-lock and calibration guidance — everything is configurable, sensible defaults included.*
![Runtime](assets/performance.png)
*Running triple virtual screens on a Radeon 780M iGPU: GPU 3D at just 14%, CPU 6%. Displays 3-4-5 are the virtual screens, 2 is the glasses, 1 is the physical monitor.*

## Requirements

- XREAL Air (1st generation, a.k.a. Nreal Air)
- Windows 10/11 (64-bit)
- A USB-C port with DisplayPort Alt Mode video output

## Roadmap

- [ ] First public release
- [ ] Setup guide and screenshots
- [ ] Configuration options for screen size, distance and curvature

## License

To be decided.
