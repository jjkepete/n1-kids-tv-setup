#!/bin/bash
# 安卓盒子无线 ADB 包装：自动起 server、自动重连
# 用法：bash n1.sh <adb 子命令>，例如 bash n1.sh devices / install -r x.apk / shell "..."
# 把 IP 换成你自己的盒子地址
IP="192.168.5.34:5555"
ADB="C:/Users/Administrator/.workbuddy/binaries/platform-tools/platform-tools/adb.exe"

# 若本机 adb 在 PATH 里，优先用它
command -v adb >/dev/null 2>&1 && ADB="$(command -v adb)"

"$ADB" start-server >/dev/null 2>&1
if ! "$ADB" devices 2>/dev/null | grep -q "${IP}[[:space:]]*device"; then
  "$ADB" connect "$IP" >/dev/null 2>&1
  for i in 1 2 3; do
    sleep 1
    "$ADB" devices 2>/dev/null | grep -q "${IP}[[:space:]]*device" && break
    "$ADB" connect "$IP" >/dev/null 2>&1
  done
fi
"$ADB" -s "$IP" "$@"
