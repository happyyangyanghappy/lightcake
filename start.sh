#!/usr/bin/env bash
# 光之蛋糕 —— Linux / 通用启动（不自动开浏览器）
cd "$(dirname "$0")" || exit 1
PORT=${1:-8766}
echo "光之蛋糕 → http://localhost:$PORT/"
if command -v python3 >/dev/null 2>&1; then
  exec python3 -m http.server "$PORT"
fi
exec python -m http.server "$PORT"
