#!/usr/bin/env python3
"""查 StudyOnTV 官方最新 release，只认 GitHub API，不猜版本号。"""
import json
import urllib.request

API = "https://api.github.com/repos/chadyi/StudyOnTV/releases/latest"


def main():
    req = urllib.request.Request(API, headers={"User-Agent": "n1-kids-tv-setup"})
    with urllib.request.urlopen(req, timeout=20) as r:
        d = json.load(r)

    print("版本:", d.get("tag_name"))
    print("发布时间:", d.get("published_at"))
    print("安装包:")
    for a in d.get("assets", []):
        mark = "  <-- 电视盒子用这个" if "Android-TV-" in a["name"] and "EU-LocalOnly" not in a["name"] else ""
        print("  {:52s} {:>9,d} B{}".format(a["name"], a["size"], mark))
        if mark:
            print("     " + a["browser_download_url"])

    print("\n本机版本: bash scripts/n1.sh shell \"dumpsys package com.studyontv.tv | grep versionName\"")
    print("覆盖安装: bash scripts/n1.sh install -r <apk>   （保留规则/题库/管理密码）")


if __name__ == "__main__":
    main()
