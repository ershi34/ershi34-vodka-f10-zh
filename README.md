# MFG-Unlocker F10 简体中文设置

截图中的 F10 菜单由 `MFGUnlocker.dll` 提供。MFG-Unlocker 官方源码已包含简体中文翻译。本仓库中的 `patches/f10-zh.patch` 和 `build.ps1` 用于修改 VODKA 0.5.5 自身的 F10 设置菜单，不会改变 MFG-Unlocker 菜单。

## 启用简体中文

1. 退出游戏。
2. 在游戏可执行文件所在目录打开 `RTX40MFG-UI.ini`，在已有的 `[Overlay]` 段加入或修改：

   ```ini
   [Overlay]
   Language=zh-CN
   ```

   如果文件中已有 `[Overlay]` 段，请直接在该段添加 `Language=zh-CN`，不要重复创建段落。

3. 保存文件并重新启动游戏。用 MFG-Unlocker 当前绑定的快捷键打开菜单（默认是 **Backspace**；如果你已设为 F10，就按 F10）。菜单语言也可以在菜单页脚选择。

要让菜单跟随 Windows 显示语言，将 `[Overlay]` 段中的设置改为：

```ini
Language=auto
```

## 官方资料

- [语言设置说明](https://github.com/dashdogy/MFG-Unlocker/blob/main/source/native/locale/README.md)
- [简体中文翻译文件](https://github.com/dashdogy/MFG-Unlocker/blob/main/source/native/locale/zh-CN.po)

本仓库只记录设置方法并保留 VODKA 源码补丁，不分发 MFG-Unlocker DLL 或游戏文件。请遵守上游项目和第三方组件的许可证。
