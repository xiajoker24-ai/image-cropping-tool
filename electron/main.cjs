const { app, BrowserWindow, dialog, shell, utilityProcess } = require("electron");
const { spawn } = require("node:child_process");
const path = require("node:path");

const port = 47821;
let server;
let terminal;
let mainWindow;
let serviceError = "";

function waitForServer(url, timeoutMs = 120_000) {
  return new Promise((resolve, reject) => {
    const deadline = Date.now() + timeoutMs;
    const check = () => {
      fetch(url)
        .then(() => resolve())
        .catch(() => {
          if (Date.now() >= deadline) {
            const detail = serviceError.trim();
            reject(new Error(detail ? `本地服务启动失败：${detail}` : "本地服务启动超时"));
          }
          else setTimeout(check, 200);
        });
    };
    check();
  });
}

function openTerminal(url) {
  if (process.platform !== "win32") return;

  const command = [
    "title Mailing Batch Crop Tool",
    "echo.",
    "echo   Mailing Batch Crop Tool is running.",
    `echo   Open: ${url}`,
    "echo.",
    "echo   Keep this window open while using the tool.",
    "echo   Closing this window stops the local service.",
  ].join(" & ");

  terminal = spawn(process.env.ComSpec || "cmd.exe", ["/k", command], {
    windowsHide: false,
  });
  terminal.once("exit", () => app.quit());
}

async function startLocalTool() {
  const devUrl = process.env.ELECTRON_START_URL;
  const url = devUrl || `http://127.0.0.1:${port}`;

  if (!devUrl) {
    const appPath = app.getAppPath();
    const cli = path.join(appPath, "node_modules", "vinext", "dist", "cli.js");
    server = utilityProcess.fork(cli, ["start", "--port", String(port)], {
      cwd: appPath,
      env: { ...process.env, WRANGLER_LOG_PATH: ".wrangler/wrangler.log" },
      stdio: "pipe",
    });
    server.stderr?.on("data", (data) => {
      serviceError += data.toString();
    });
    await waitForServer(url);
  }

  if (process.platform === "darwin") {
    mainWindow = new BrowserWindow({
      width: 1440,
      height: 960,
      minWidth: 960,
      minHeight: 700,
      autoHideMenuBar: true,
      title: "麦领批量裁剪工具",
    });
    await mainWindow.loadURL(url);
  } else {
    openTerminal(url);
    await shell.openExternal(url);
  }
}

app.whenReady().then(startLocalTool).catch((error) => {
  dialog.showErrorBox("麦领批量裁剪工具", `启动失败：${error.message}`);
  app.quit();
});

app.on("window-all-closed", () => app.quit());
app.on("before-quit", () => {
  terminal?.kill();
  server?.kill();
});
