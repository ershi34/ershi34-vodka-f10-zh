# VODKA v0.8.1 F10 简体中文汉化

本仓库提供 **VODKA v0.8.1** 游戏内 **F10 设置菜单**的完整简体中文汉化补丁与构建脚本。补丁基于上游 [`skuza-oss/vodka`](https://github.com/skuza-oss/vodka) 标签 `v0.8.1`（提交 `da4549a766325faecbd58d7c0b830b1614d2b44b`）。

![VODKA v0.8.1 F10 简体中文菜单预览](assets/preview-f10-zh.jpg)

## 功能亮点

- **F10 菜单全量中文化**：涵盖「图形 / 显示 / 控制 / 按键绑定 / 高级」全部标签页、显卡/CPU 瓶颈提示、显存占用栏、右侧选项说明与生效时机、底部快捷键提示（`F10 隐藏` / `Tab 切换标签`）及「恢复默认」按钮。
- **自动回退 Windows 系统自带中文字体**：在 `larp-overlay` 中增加 CJK 字形回退，自动加载系统自带的微软雅黑 / 黑体 / 宋体（`msyh.ttc` / `msyhbd.ttc` / `simhei.ttf` / `simsun.ttc`），**无需额外放置外部字体文件**。
- **中文断行排版适配**：支持中文字符与常见全角标点避头尾换行，避免设置说明超出卡片边界或截断。
- **编译期复用启动器翻译表**：`crates/larp-hle/build.rs` 在编译期自动解析 `launcher/src/locales/zh-CN.ts` 生成二分查找表，并与 `zh_cn.rs` 中的 F10 菜单专属翻译联动。

## 下载与安装（普通玩家）

1. 前往本仓库的 **[Releases (`v0.8.1`)](https://github.com/ershi34/ershi34-vodka-f10-zh/releases/tag/v0.8.1)** 下载 `vodka-f10-zh-CN.exe`（或下载 `VODKA-v0.8.1-F10-zh-CN.zip` 解压）。
2. 打开你本机的 VODKA v0.8.1 安装目录，先**备份**原有的 `vodka.exe`（例如重命名为 `vodka.exe.bak`）。
3. 将下载的 `vodka-f10-zh-CN.exe` 复制到该目录并重命名为 `vodka.exe`。
4. 正常启动游戏，进入游戏后按 **`F10`** 即可呼出简体中文设置菜单。

> **注意**：仅适用于 **VODKA v0.8.1**，不同版本的 `vodka.exe` 请勿混用。

### 文件校验（SHA-256）

- `vodka-f10-zh-CN.exe`：`460f1ff7f748233bf99e00e3166921020c3080c13ad5dfa5d5f0fd4cf2560cdd`
- `patches/f10-zh-v0.8.1.patch`：`0ec5771b716b33252eff625bd5830d6d8cd41cf6eb3bf0d9a7c28dd90708dd20`

## 从源码构建（开发者）

环境要求：
- Windows 10/11（64 位）
- Rust `1.98.1` 与 `x86_64-pc-windows-msvc` target（与上游 `rust-toolchain.toml` 一致）
- Visual Studio Build Tools（含 MSVC C++ 工具链与 Windows SDK）

步骤：

```powershell
# 1. 克隆上游 VODKA v0.8.1
git clone https://github.com/skuza-oss/vodka.git vodka-src
git -C vodka-src checkout da4549a766325faecbd58d7c0b830b1614d2b44b

# 2. 应用补丁并编译（产物位于 vodka-src\target\x86_64-pc-windows-msvc\release\vodka.exe）
.\build.ps1 -SourceDir .\vodka-src
```

仅应用补丁但不立即编译：

```powershell
.\build.ps1 -SourceDir .\vodka-src -SkipBuild
```

## 补丁修改清单

完整补丁位于 [`patches/f10-zh-v0.8.1.patch`](patches/f10-zh-v0.8.1.patch)，共涉及 **7 个源码文件**（+791 / -13 行）：

- `crates/larp-hle/build.rs`（新增）：编译期解析 `launcher/src/locales/zh-CN.ts` 生成简体中文静态查询表
- `crates/larp-hle/src/settings/menu.rs`：引入 `zh_cn` 模块
- `crates/larp-hle/src/settings/menu/view.rs`：在构建 `SettingsView` 后调用 `zh_cn::translate_view`
- `crates/larp-hle/src/settings/menu/zh_cn.rs`（新增）：F10 菜单分类、选项、数值、状态栏、瓶颈提示与按键提示简体中文翻译
- `crates/larp-overlay/src/settings/draw.rs`：汉化固定界面标签（「关闭」「显存使用」及中文句号拼接）
- `crates/larp-overlay/src/settings/layout.rs`：汉化重置按钮文案（「恢复默认」）
- `crates/larp-overlay/src/text.rs`：增加 Windows 系统 CJK 字体动态回退与中文自动换行逻辑

## 开源许可

本补丁及衍生二进制文件遵循上游项目 `skuza-oss/vodka` 相同的 **GNU General Public License v3.0 (GPL-3.0)** 协议发布，详见 [`LICENSE`](LICENSE)。
