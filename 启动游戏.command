#!/bin/bash
# 双击运行：启动本地服务器并在浏览器中打开游戏（摄像头需要 localhost 环境）
cd "$(dirname "$0")"
PORT=8790
python3 -m http.server $PORT >/dev/null 2>&1 &
SERVER_PID=$!
sleep 1
open "http://localhost:$PORT/index.html"
echo "游戏已在浏览器打开：http://localhost:$PORT/index.html"
echo "关闭此窗口即可停止服务器。"
trap "kill $SERVER_PID" EXIT
wait $SERVER_PID
