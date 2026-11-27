# 实测踩过的坑

## 入口层

- **极简桌面不等于锁住**：Simple TV Launcher 的磁贴是手工摆放的，左上角九宫格「Applications」能进全部应用列表。它没有隐藏应用、没有应用锁，必须靠系统应用锁兜底。
- **换磁贴要先解锁**：右上 Preferences → 输入 PIN → 关掉「锁定图标」勾选框，改完再勾回去，否则怎么拖都不生效。
- 部分机型改默认桌面后，还要去系统设置 → 应用 → 默认应用里手动把桌面改成「题了个题」。

## 内容层

- 儿童模式下侧栏只留「历史 + 动态」，动态页左侧列白名单 UP，相关推荐、「全部动态」入口要一起收掉，否则白名单形同虚设。
- 白名单为空时应显示空列表且不发请求，不要退化成「显示推荐」。
- 不登录 B 站账号时动态页会提示「该功能需要登录后才可以使用」，先确认账号状态再排查代码。
- PIN 弹窗设成 4 位、输满自动提交，默认焦点落在「1」，遥控器方向键 + 确认就能改；测试用的 1234 记得改掉。
- 编译 kkkunny/blt（Flutter）的坑：Flutter 版本与 Dart 依赖不匹配要降 `path_provider` / `package_info_plus`；gradle 仓库换阿里云镜像；AGP 9.1 需手加 Kotlin 插件；R8 要有空的 `proguard-rules.pro`；`gradle.properties` 的 `-Xmx8G` 会 OOM，改 3G。

## 时长层

- **被锁定时整台机器被 GateActivity 占死，按 Home 也出不来**，只能 `am force-stop com.studyontv.tv` 临时解禁。
- 重新打开家长入口：学习页标题连点 5 次，或焦点在最上方时遥控器「上」短按 5 次。
- 家长面板打不开时先分清三种情况：管理密码不对（首装时设的，不是默认 1234）、浏览器缓存了旧前端（开无痕窗口）、地址被浏览器强制跳成 https。盒子 IP 和端口用 `curl http://<IP>:8099/admin/` 验，返回 200 就不是服务的问题。
- 升级后前端 JS 文件名会变，旧缓存会白屏，强制刷新一次。
- 覆盖安装会重启管控进程，装完看一眼锁屏页有没有正常弹出。

## 游戏层（RetroArch）

- 顶栏显示「1.22.2 - No Core」不是坏了：从 Load Content → Start Directory 选游戏会自动带上对应核心。
- 手柄全键失效通常是 `input_player1_*_btn` 全是 `nul`（autoconfig 资产没下载），要按官方 android autoconfig 补键值。
- 缺 assets 时 GLUI 会回退 rgui，主菜单没有 Settings，中文还会变问号；换 ozone 菜单 + 中文字体解决。
