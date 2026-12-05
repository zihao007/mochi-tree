#!/bin/bash
# 双击即可：起本地服务 + Cloudflare 快速隧道，得到一个临时公网地址（不需要任何账号）
# 关掉这个终端窗口，公网地址立即失效。
cd "$(dirname "$0")" || exit 1

PORT=8787
while lsof -nP -iTCP:"$PORT" -sTCP:LISTEN >/dev/null 2>&1; do PORT=$((PORT + 1)); done

CFD="$HOME/bin/cloudflared"
[ -x "$CFD" ] || CFD="/Users/huangzongze/Documents/deepseek-harness/default-workspace/bin/cloudflared"

echo "本地预览： http://127.0.0.1:${PORT}/"
python3 -m http.server "$PORT" --bind 127.0.0.1 &
SRV=$!
trap 'kill "$SRV" 2>/dev/null' EXIT

if [ -x "$CFD" ]; then
  echo "正在向 Cloudflare 申请临时公网地址，几秒后下面会出现 https://xxx.trycloudflare.com ……"
  "$CFD" tunnel --url "http://127.0.0.1:${PORT}" --no-autoupdate 2>&1 | grep --line-buffered -E "trycloudflare.com|ERR|error"
else
  echo "未找到 cloudflared，本次只提供本地地址。装法：brew install cloudflared"
  wait "$SRV"
fi
