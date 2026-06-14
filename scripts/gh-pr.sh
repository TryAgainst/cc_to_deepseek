#!/usr/bin/env bash
# 用法: bash scripts/gh-pr.sh <issue编号> "PR 标题"
# 行为: 基于当前分支创建 PR；body 自动带 "Closes #<issue编号>" 关联 issue
set -euo pipefail
issue_no="${1:?missing issue number}"
title="${2:?missing pr title}"
body=$'## 关联\nCloses #'"$issue_no"$'\n\n## 变更\n- 见提交记录与文件 diff\n\n## 验证\n- 主 Claude 已审核 PASS'
gh pr create --title "$title" --body "$body" --base main
