#!/bin/bash
set -euo pipefail

DEST="${HOME}/Downloads/MagicExit"
ZIP_URL="https://github.com/happygirrrrl1984-web/magic-exit/archive/refs/heads/main.zip"
TMP="$(mktemp -d)"
CHROME_APP="/Applications/Google Chrome.app"

cleanup() {
  rm -rf "$TMP"
}
trap cleanup EXIT

if ! command -v curl >/dev/null 2>&1; then
  echo "没有找到 curl，无法下载。"
  exit 1
fi

if ! command -v unzip >/dev/null 2>&1; then
  echo "没有找到 unzip，无法解压。"
  exit 1
fi

echo "正在下载 Magic Exit…"
mkdir -p "${HOME}/Downloads"
curl -fsSL "$ZIP_URL" -o "$TMP/magic-exit.zip"

echo "正在解压到 ${DEST}…"
unzip -q "$TMP/magic-exit.zip" -d "$TMP"
rm -rf "$DEST"
mkdir -p "$DEST"

shopt -s dotglob nullglob
extracted=("$TMP"/magic-exit-*)
if [[ ${#extracted[@]} -eq 0 || ! -d "${extracted[0]}" ]]; then
  echo "下载的压缩包内容不完整。"
  exit 1
fi
mv "${extracted[0]}"/* "$DEST/"

if [[ ! -f "$DEST/index.html" ]]; then
  echo "没有找到 index.html。"
  exit 1
fi

echo "正在清除 macOS 隔离标记…"
if command -v xattr >/dev/null 2>&1; then
  xattr -dr com.apple.quarantine "$DEST" 2>/dev/null || true
fi
chmod +x "$DEST/启动魔法离场.command" 2>/dev/null || true
chmod +x "$DEST/install.sh" 2>/dev/null || true

if [[ -d "$CHROME_APP" ]]; then
  echo "正在用 Chrome 打开 Magic Exit…"
  open -a "Google Chrome" "$DEST/index.html"
else
  echo "没有找到 Google Chrome，改为用系统默认浏览器打开。"
  open "$DEST/index.html"
fi

echo "完成。文件在：${DEST}"
echo "请允许浏览器使用摄像头。会议里请采集这个窗口，再把 OBS 虚拟摄像机选进会议。"
