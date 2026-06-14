#!/usr/bin/env bash
# 用法: bash scripts/gh-issue.sh "标题" body.md
# 输出: 创建后的 issue URL，最后一行只打印 issue 编号
set -euo pipefail
title="${1:?missing title}"
body_file="${2:?missing body file path}"
[[ -f "$body_file" ]] || { echo "body file not found: $body_file" >&2; exit 1; }
url=$(gh issue create --title "$title" --body-file "$body_file")
echo "$url"
echo "$url" | grep -oE '/issues/[0-9]+' | grep -oE '[0-9]+'
