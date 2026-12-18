# VODKA v0.7.7 F10 简体中文汉化

本仓库提供 VODKA v0.7.7 的 F10 设置菜单简体中文汉化，以及启动器 zh-CN 本地化，共 7 个源码文件。补丁基于上游 skuza-oss/vodka 提交 6a4f304a73eb96a7ba3504a956ec93f4d6527614。

旧版 VODKA 0.5.5 补丁仍保留在仓库中，供旧版本构建使用。

## 下载与安装

从 [v0.7.7 Release](https://github.com/ershi34/ershi34-vodka-f10-zh/releases/tag/v0.7.7) 下载 vodka-f10-zh-CN.exe。先备份 VODKA 安装目录里的原始 vodka.exe，再将下载的文件放入该目录并命名为 vodka.exe。

文件 SHA-256：996eeec1513ce04b707b01dcfc2047e33a8e2a943ac3ea0f9160d40664759778

## 从源码构建

需要 Windows、Rust 1.98.1、x86_64-pc-windows-msvc target 和 Visual Studio Windows Build Tools（含 MSVC C++ build tools 与 Windows SDK）。在干净的上游 6a4f304 源码副本中运行：

    .\build.ps1 -SourceDir C:\path\to\vodka

脚本应用补丁并运行指定的 Cargo release 构建，产物为 SourceDir\target\x86_64-pc-windows-msvc\release\vodka.exe。构建使用 RUSTFLAGS=-C target-cpu=x86-64-v3、fat LTO 和 1 个 codegen unit。

## 补丁文件

补丁覆盖以下 7 个文件：

- crates/larp-gpu/Cargo.toml
- crates/larp-gpu/src/overlay.rs
- crates/larp-gpu/src/overlay/font.rs
- crates/larp-hle/build.rs
- crates/larp-hle/src/settings/menu.rs
- crates/larp-hle/src/settings/menu/fov.rs
- launcher/src/locales/zh-CN.ts

完整补丁：patches/f10-zh-v0.7.7.patch
