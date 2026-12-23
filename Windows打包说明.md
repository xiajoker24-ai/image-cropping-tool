# Windows EXE 打包说明

## 准备

1. 将整个 `work` 文件夹复制到一台 Windows 64 位电脑，例如桌面。
2. 安装 Node.js 22.13 或更高版本。安装后打开命令提示符，执行 `node -v`，确认能显示版本号。
3. 保持网络连接。首次打包会下载 Windows 的 Electron 和原生依赖，通常需要几分钟。

## 一键打包

双击 `Build-Windows.bat`，等待窗口显示“Build complete”。脚本会自动：

- 安装适配 Windows 的依赖；
- 构建图片裁剪工具；
- 生成 Windows 可执行程序目录；
- 自动打开生成目录。

## 发送给最终用户

打包完成后，进入：

```text
work\release\win-unpacked
```

将 `win-unpacked` 整个文件夹压缩为 ZIP 后发送。不能只发送里面的 `MailingBatchCropTool.exe`，同目录的 `resources`、`locales` 和 DLL 文件都必须保留。

最终用户解压 ZIP 后，双击：

```text
MailingBatchCropTool.exe
```

程序会打开终端，启动本地服务后自动在浏览器中打开：

```text
http://127.0.0.1:47821
```

使用期间请保持终端窗口开启，关闭终端会停止工具。

## 常见问题

### 出现“找不到原生模块”

不要从 Mac 直接复制已生成的 `release` 文件夹。必须在 Windows 上运行 `Build-Windows.bat`，这样依赖会按 Windows 平台重新下载并打入发布包。

### Windows 提示未知发布者

该工具目前未配置商业代码签名证书。确认文件来自可信来源后，可在提示页面点击“更多信息”，再选择“仍要运行”。
