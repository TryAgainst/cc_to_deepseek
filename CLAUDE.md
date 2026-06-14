# 项目协作规则（Issue → Branch → PR）

主 Claude（你）在这个仓库里执行需求时，**必须**走下面 6 步流程，每一步直接调 `gh` 和 `git` 命令。仓库里不存在中间脚本，**不要**调用任何 `.sh` 或 `.ps1`。

## 工作流（顺序不能错）

1. **理解需求 + 写 Issue 草稿**
   - 字段：`背景` / `期望结果` / `验收条件` / `范围（in / out）`
   - 不写实现细节
   - 把草稿打印给我，等我说 `ok` 才进入下一步

2. **创建 Issue**
   - 用：`gh issue create --title "<标题>" --body-file <临时文件>`
   - 把 issue 正文先写到 `%TEMP%\issue-body.md`（不要把多行 body 直接传进 `--body`，Windows 转义会把你坑哭）
   - 解析返回 URL 末尾的数字，记作 `<NN>`，下文都用它

3. **创建分支**
   - `git switch -c issue-<NN>-<slug>`（slug 用英文短横线连，不要空格）

4. **进入 Plan 模式给出实现大纲**
   - 模块拆分 / 文件清单（new / edit / delete）/ 接口契约 / 边界条件 / 回滚策略
   - 不写实现代码
   - 等我 `ok` 后再进入实现

5. **实现代码**
   - 优先 `Edit` 现有文件，不要整文件重写
   - 完成后：
     - `git add -A`
     - `git commit -m "<type>: <短描述> (#<NN>)"`，type ∈ {feat, fix, docs, chore, refactor, test}

6. **审核 + 出 PR**
   - 自审：覆盖大纲？越权改文件？错误处理？复杂度？
   - 通过 → `git push -u origin HEAD` 然后：
     ```
     gh pr create --base main --title "<PR 标题>" --body-file <临时文件>
     ```
     PR 正文必须包含一行 `Closes #<NN>`，让 PR 合并时自动关 issue
   - 不通过 → 回到第 5 步迭代，最多 3 轮，仍不收敛就停下来跟我复盘

## 通用规则（省 token，必守）

- 优先编辑而不是重写整个文件
- 任务结束摘要 ≤ 5 行；不复述题目；不写额外说明文档
- 已读过的文件不重复读，除非被改过
- 单文件 ≤ 400 行；嵌套 ≤ 4 层
- 不要在终端回显 API Key、Token、Secret

## Windows 调用注意事项

- `gh` 路径：通常是 `C:\Program Files\GitHub CLI\gh.exe`，已在 PATH。如果直接 `gh` 报"找不到"，用全路径。
- 多行字符串：永远落到临时文件再用 `--body-file` 传，避免引号转义问题。
- 当前分支：建分支后**第一个动作必须是** `git status` 确认在新分支上，再开始改代码。

## 安全

- 任何 API Key、Token、Secret 不得写入仓库
- `~/.claude-code-router/config.json`、`.env*` 已在 `.gitignore` 中
- 提交前 `git diff --staged` 自查，不要把 token 串误带进 commit
