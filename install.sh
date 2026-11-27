#!/usr/bin/env bash
# 把本 Skill 装进 WorkBuddy 的用户级 skills 目录
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.workbuddy/skills/n1-kids-tv-setup"
mkdir -p "$DEST"
cp -r "$SRC"/. "$DEST"/
echo "已安装到: $DEST"
echo "现在可以跟 Agent 说：帮我给 N1 装一套孩子能用的系统"
