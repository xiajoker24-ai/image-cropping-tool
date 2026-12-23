# 麦领批量裁剪工具

一款在本机浏览器或桌面应用中运行的批量图片处理工具，适用于商品图、素材图和社媒图的统一裁剪与水印导出。

图片仅在用户设备上读取和处理，不会上传到服务器。

## 功能

- 批量上传、拖拽追加 JPG、PNG、WebP、BMP、GIF、TIFF 等图片。
- 固定 `1:1` 正方形裁剪，可拖动裁剪框、拖动四角缩放，并始终限制在原图范围内。
- 单区域或双区域裁剪；单区域是默认模式。
  - 正方形原图默认居中裁剪，边长为原图的 70%。
  - 长方形原图默认使用长边的 45% 作为裁剪边长，靠左并在另一方向居中。
- 为每张裁剪图独立调整图片水印的位置与大小。
- 导出前可将现有水印替换为另一张水印图，并保持原水印的位置和大小；若新旧水印比例不同，新水印会等比显示，不被拉伸。
- 设置导出尺寸（默认 `2000 × 2000` 像素）及文件命名规则。
- 将全部裁剪结果打包为 ZIP 下载。

## 本地开发运行

### 环境要求

- Node.js 22.13 或更高版本。

### 启动网页版本

```bash
npm install
npm run dev
```

在终端显示的本地地址打开页面，通常是 `http://localhost:3000`。

## 使用流程

1. 上传或拖入需要处理的图片。
2. 选择单区域或双区域裁剪；切换模式会把当前图片应用为该模式的默认裁剪区域。
3. 按需要移动和缩放裁剪框，查看各区域预览。
4. 可选：上传水印，在每个裁剪框中拖动或缩放水印。
5. 在导出选项中设置输出尺寸和文件命名规则。
6. 点击“开始批量裁剪”，浏览器会下载 ZIP 文件。
7. 如需以相同水印外框再次导出，选择“替换水印后再次导出”，选择新水印后重新点击导出即可。

## Windows 打包和使用

在 Windows 64 位电脑上解压源码，进入项目目录后双击 `Build-Windows.bat`。首次打包需要联网下载依赖，并要求安装 Node.js 22.13 或更高版本。

打包完成后的目录为：

```text
release\win-unpacked
```

将整个 `win-unpacked` 文件夹压缩后交给最终用户。用户解压后双击：

```text
MailingBatchCropTool.exe
```

工具会启动本地服务并自动在浏览器打开页面。使用期间请保持随应用打开的命令行窗口开启。

详细说明见 [Windows打包说明.md](./Windows打包说明.md)。

## macOS 打包和使用

当前脚本用于 Apple Silicon（M1/M2/M3/M4）Mac。在 Mac 上执行：

```bash
npm install
npm run desktop:build:mac
```

完成后，在 `release/` 中取得类似下列文件：

```text
麦领批量裁剪工具-0.1.0-arm64.dmg
```

交付时只发送 `.dmg` 文件。用户双击 DMG 后，将应用拖入“应用程序”文件夹再启动。

当前版本未进行 Apple 签名和公证；若系统提示“已损坏”或无法验证开发者，请确认来源可信后在终端执行：

```bash
xattr -rd com.apple.quarantine "/Applications/MailingBatchCropTool.app"
open "/Applications/MailingBatchCropTool.app"
```

这两行命令只会移除该指定应用的 macOS 隔离标记，然后打开应用。

详细说明见 [Mac打包说明.md](./Mac打包说明.md)。

## 常用命令

```bash
# 启动网页开发服务
npm run dev

# 构建网页生产版本
npm run build

# Windows 桌面版本构建（需在 Windows 上执行）
npm run desktop:build

# Apple Silicon macOS DMG 构建（需在 Mac 上执行）
npm run desktop:build:mac
```

## 项目结构

- `app/page.tsx`：裁剪、水印、预览和 ZIP 导出功能。
- `app/globals.css`：工具界面样式。
- `electron/main.cjs`：本地服务与 Electron 桌面启动逻辑。
- `Build-Windows.bat`：Windows 一键打包脚本。
- `Mac打包说明.md`、`Windows打包说明.md`：各平台打包与交付说明。
