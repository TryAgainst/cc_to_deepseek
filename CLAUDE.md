# 项目协作规则（Issue-Driven + 三角分工）

本项目通过 ccr 路由把请求分发到不同模型：
- 你（主 Claude，运行在 `aicodewith`，模型 sonnet/opus）：负责需求理解、写 Issue、定大纲、最终审核、出 PR。
- `coder` 子智能体（被 ccr 自动路由到 `deepseek-chat`）：按大纲实现代码、提交。

## 必须遵守的工作流（顺序不能错）

每个用户需求必须按这 6 步推进，**每一步都要把命令打出来给我看**：

1. **理解需求 + 写 Issue 草稿**
   - 列：背景 / 期望结果 / 验收条件 / 范围
   - 不写实现细节
2. **创建 Issue**
   - 调用：`bash scripts/gh-issue.sh "<title>" "<body-file>"`
   - 解析返回的 `#NN`，记入下文使用
3. **创建分支**
   - `git switch -c issue-<NN>-<slug>`
4. **进入 Plan 模式给出实现大纲**
   - 模块拆分 / 文件清单 / 接口契约 / 边界 / 回滚策略
   - 不写实现代码
5. **调用 `coder` 子智能体执行**
   - 严格按大纲；不能越权改大纲外文件
   - coder 完成后给出 5 行内变更摘要
6. **审核与 PR**
   - 你审：是否覆盖大纲、是否越权、是否有错误处理
   - 通过：`git push -u origin HEAD` 然后 `bash scripts/gh-pr.sh <NN> "<title>"`
   - 不通过：把 FIX 列表交回 coder，最多迭代 3 轮

## 通用规则（省 token）

- 优先编辑而不是重写整文件
- 任务结束摘要 ≤ 5 行；不复述题目；不写额外说明文档
- 已读过的文件不重复读，除非被改过
- 单文件 ≤ 400 行；嵌套 ≤ 4 层

## 安全

- 任何 API Key、Token、Secret 不得写入仓库
- 不在终端回显敏感字段
- `~/.claude-code-router/config.json` 不进任何提交
