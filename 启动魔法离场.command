#!/bin/zsh
set -e
DIR="${0:A:h}"
HTML="$DIR/MagicExit.html"
CHROME_APP="/Applications/Google Chrome.app"
CHROME_BIN="$CHROME_APP/Contents/MacOS/Google Chrome"

if [[ ! -f "$HTML" ]]; then
  osascript -e 'display alert "没有找到 MagicExit.html" message "请把启动脚本和 MagicExit.html 放在同一个文件夹里。" as critical'
  exit 1
fi

if [[ ! -d "$CHROME_APP" ]]; then
  osascript -e 'display alert "没有找到 Google Chrome" message "请先安装 Chrome，或直接用 Chrome 打开同目录下的 MagicExit.html。" as critical'
  exit 1
fi

URL="file://${HTML// /%20}"
nohup "$CHROME_BIN" --app="$URL" --start-fullscreen --window-size=1280,720 --hide-crash-restore-bubble --disable-session-crashed-bubble >/dev/null 2>&1 &
