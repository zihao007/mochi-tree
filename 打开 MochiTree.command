#!/bin/bash
# 双击本文件即可在浏览器里打开 MochiTree（本地网页，无需联网装环境）
cd "$(dirname "$0")" || exit 1
PORT="${1:-8787}"

# 端口被占用就自动往后找一个空闲端口
while lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; do
  PORT=$((PORT + 1))
done

URL="http://127.0.0.1:${PORT}/"
echo "MochiTree 已启动：$URL"
echo "（关闭这个终端窗口即停止本地服务）"
( sleep 1; open "$URL" ) &
exec python3 -m http.server "$PORT" --bind 127.0.0.1
