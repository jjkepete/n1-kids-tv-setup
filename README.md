# N1 儿童电视系统 · 搭建 Skill

把一台刷了第三方系统的安卓电视盒子（斐讯 N1 等），改成孩子能自己用的系统。给 AI Agent 用的一份可复用说明：问清需求 → 四层结构 → 安装命令 → 后台配置 → 升级维护。

## 这套系统解决什么

第三方系统什么 App 都能装，应用锁和极简桌面也堵不住九宫格里的全部应用列表。孩子坐那儿能连着看几个小时短视频。这套做法不靠「锁死」，而是四层一起上：

1. **入口层** — 极简桌面 + 系统应用锁，没勾选的 App 打开要 PIN
2. **内容层** — B 站客户端改儿童模式，只列白名单 UP，收掉推荐和相关视频
3. **时长层** — 题了个题（StudyOnTV）：答对一组题换一段时间，到点回锁屏
4. **兜底层** — 默认桌面、防卸载、后台保活、权限隔离

装完这套，遥控器可以交回孩子手里，不用大人守着按。

## 怎么用

**给 AI Agent**：把 `SKILL.md` 连同 `references/`、`scripts/` 一起放进你的 skills 目录（WorkBuddy 是 `~/.workbuddy/skills/`），然后说一句「帮我给 N1 装一套孩子能用的系统」。Agent 会先按五轮问题把需求问全，确认后再动手。

**自己看**：直接读 `SKILL.md`，`references/` 里是项目清单、ADB 命令、后台配置和踩坑记录，`scripts/` 里有两个能直接跑的脚本。

```bash
bash install.sh                       # 装到 ~/.workbuddy/skills/
python scripts/check_updates.py       # 查 StudyOnTV 最新版本
```

## 文件

| 文件 | 内容 |
|---|---|
| `SKILL.md` | 五轮需求确认、四层结构、安装顺序、升级与边界 |
| `references/projects.md` | 开源项目、仓库地址、包名、选包注意 |
| `references/adb.md` | 连接、装包、截图、uiautomator、强制停止 |
| `references/config.md` | 后台分区、孩子档案位置、配置项、常用 API |
| `references/troubleshooting.md` | 实测踩过的坑 |
| `scripts/n1.sh` | 无线 ADB 包装（自动重连） |
| `scripts/check_updates.py` | 查官方最新 release |

## 用到的开源项目

| 用途 | 项目 |
|---|---|
| 先学再看 / 时间管控 | [chadyi/StudyOnTV](https://github.com/chadyi/StudyOnTV)（题了个题） |
| B 站 TV 客户端（儿童模式原型） | [kkkunny/blt](https://github.com/kkkunny/blt) |
| B 站 TV 客户端（对照） | [xiaye13579/BBLL](https://github.com/xiaye13579/BBLL) |
| 极简桌面 | [alescdb/LauncherTV](https://github.com/alescdb/LauncherTV) |
| 复古游戏 | [libretro/RetroArch](https://github.com/libretro/RetroArch)、[Swordfish90/Lemuroid](https://github.com/Swordfish90/Lemuroid) |

## 两句提醒

- 管理密码、儿童模式 PIN、大模型 API Key 都由你自己保管，这份 Skill 里不含任何密钥，也别把它们贴进聊天窗口。
- 覆盖安装（`adb install -r`）会保留规则、题库和管理密码；别先卸载再装。

## 许可

MIT，见 `LICENSE`。这套是基于上面几个开源项目的使用与配置说明，不是它们的替代品，项目本身的许可请到各自仓库查看。
