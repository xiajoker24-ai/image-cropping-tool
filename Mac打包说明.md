# macOS DMG 打包与使用说明

## 打包准备

1. 在 Apple 芯片（M 系列）Mac 上解压源码包并进入 `work` 文件夹。
2. 安装 Node.js 22.13 或更高版本。
3. 保持网络连接。首次打包会下载 Electron 和项目依赖。

## 生成 DMG

在终端执行：

```bash
npm install
npm run desktop:build:mac
```

打包完成后，DMG 文件位于：

```text
work/release/
```

文件名类似：`麦领批量裁剪工具-0.1.0-arm64.dmg`。

## 交付给用户

将 `release` 文件夹中的 `.dmg` 文件直接发送给用户即可。不要发送 `win-unpacked` 文件夹，也不需要发送源码、`node_modules` 或 Node.js。

## 用户安装和打开

1. 双击 `.dmg` 文件。
2. 将“麦领批量裁剪工具”拖入“应用程序”文件夹。
3. 从“应用程序”打开工具。
4. 因此版本未进行 Apple 签名和公证，若 macOS 提示无法验证开发者：在“应用程序”中按住 Control 点击应用，选择“打开”，再在确认窗口选择“打开”。

工具启动后会直接显示裁剪界面；所有图片均在本机处理。关闭工具窗口会停止本地服务。
