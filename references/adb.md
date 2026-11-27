# ADB 常用命令

盒子无线 ADB 默认端口 5555，把下面所有 `192.168.5.34` 换成实际 IP。`scripts/n1.sh` 已经封装了连接和重连。

```bash
bash scripts/n1.sh devices
bash scripts/n1.sh connect 192.168.5.34:5555      # 断开后重连
```

## 装包 / 查版本

```bash
bash scripts/n1.sh install -r SomeApp.apk
bash scripts/n1.sh shell "dumpsys package com.studyontv.tv | grep -E 'versionName|lastUpdateTime'"
bash scripts/n1.sh shell "pm list packages -3"
```

`install -r` 是覆盖安装，**保留应用数据**（规则、题库、管理密码都在）。不要先卸载再装。

## 查进程 / 解管控

```bash
bash scripts/n1.sh shell "pidof com.studyontv.tv"
bash scripts/n1.sh shell "am force-stop com.studyontv.tv"   # 被 GateActivity 占死时临时解禁
bash scripts/n1.sh shell "dumpsys activity activities | grep mResumedActivity"
```

## 截图与界面结构

```bash
bash scripts/n1.sh shell "screencap -p /data/local/tmp/x.png"
bash scripts/n1.sh pull //data/local/tmp/x.png ./x.png       # 注意双斜杠，MSYS 会吃路径
bash scripts/n1.sh shell "uiautomator dump /data/local/tmp/u.xml && cat /data/local/tmp/u.xml"
```

- `exec-out screencap` 有时返回 0 字节，改用上面「先落盘再 pull」的写法
- uiautomator 的 bounds 是 1920×1080 坐标系，截图常被缩放，换算一下再点
- 遥控器输入：`bash scripts/n1.sh shell "input keyevent 19/20/21/22/23"`（上/下/左/右/确认）
- 长按：`bash scripts/n1.sh shell "input swipe x y x y 2000"`

## 查后台服务

```bash
curl -s -o /dev/null -w "%{http_code}" http://192.168.5.34:8099/admin/
```

返回 200 说明盒子上的 HTTP 服务活着；`/api/*` 未带 token 返回 401 是正常的，不是坏了。
