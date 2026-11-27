# 用到的开源项目

| 用途 | 项目 | 仓库 | 包名 / 版本 |
|---|---|---|---|
| 先学再看、时间管控 | 题了个题 StudyOnTV | `chadyi/StudyOnTV` · https://github.com/chadyi/StudyOnTV | `com.studyontv.tv`，本机 0.5.8 |
| B 站 TV 客户端（儿童模式原型） | BLT | `kkkunny/blt` · https://github.com/kkkunny/blt | `com.kkkunny.blt`，Flutter |
| B 站 TV 客户端（对照 / 备用） | BBLL | `xiaye13579/BBLL` · https://github.com/xiaye13579/BBLL | `com.xx.blbl` |
| 极简桌面 | Simple TV Launcher / LauncherTV | `alescdb/LauncherTV` · https://github.com/alescdb/LauncherTV | `org.cosinus.launchertv` |
| 复古游戏模拟器 | RetroArch | `libretro/RetroArch` · https://github.com/libretro/RetroArch | `com.retroarch.aarch64` |
| 复古游戏模拟器（备选） | Lemuroid | `Swordfish90/Lemuroid` · https://github.com/Swordfish90/Lemuroid | `com.swordfish.lemuroid` |

第三方系统自带的应用锁、投屏、文件管理不在上表，按设备实际系统为准。

## 选包注意

StudyOnTV 每个 release 出四个包：

- `StudyOnTV-Android-TV-vX.Y.Z.apk` — 电视 / 盒子，**本项目用这个**
- `StudyOnTV-Mobile-vX.Y.Z.apk` — 手机 / 平板
- `-EU-LocalOnly-` 两个变体 — 仅本地隐私版，砍掉了在线更新、云端 AI、在线题库

国内拉 GitHub 慢时，项目 README 提供 Gitee 镜像和蒲公英备用下载，代码、tag、安装包一致。

## 版本事实

- 首个公开版本 2026 年 11 月 2 日
- 11 月 27 日本机从 0.5.6 升到 0.5.8（0.5.6 是 11 月 24 日通过应用内更新装的）
- 迭代频率很高，别写死版本号，每次用 `scripts/check_updates.py` 查

## 共享题库

StudyOnTV 的在线题库市场有独立仓库，App 内会自动在 GitHub / Gitee 之间切换，不用手改地址。
