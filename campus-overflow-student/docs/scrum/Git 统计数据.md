# Git 统计数据

> 统计时间：2026-12-15
> 数据来源：GitHub CLI (`gh`) + 本地 Git 仓库
> 仓库：https://github.com/hbuas-se-2026fall/cs2411-team02-campus-overflow-2-

---

## （一）每人提交数（不含合并提交）

命令：`git shortlog -sne --no-merges main`

### main 分支

| 提交数 | 作者 | 邮箱 |
|--------|------|------|
| 37 | youngbv | pixrin6@outlook |
| 24 | ty666-lang | 3483327248@qq.com |
| 9 | Vesper | yuhe435648700@qq.com |
| 5 | Vespersea | yuhe435648700@qq.com |
| 2 | zyxd336 | 2328668081@qq.com |
| 1 | youngbv | pixrin6@outlook.com |

### 所有分支（含 feature 分支）

命令：`git shortlog -sne --no-merges --all`

| 提交数 | 作者 | 邮箱 |
|--------|------|------|
| 37 | youngbv | pixrin6@outlook |
| 34 | ty666-lang | 3483327248@qq.com |
| 14 | Vesper | yuhe435648700@qq.com |
| 8 | zyxd336 | 2328668081@qq.com |
| 6 | Vespersea | yuhe435648700@qq.com |
| 1 | youngbv | pixrin6@outlook.com |

> 注：Vesper 和 Vespersea 为同一人的两个 Git 配置（吴超阳），youngbv 的两个邮箱也为同一人。合并后实际为 4 名团队成员。

---

## （二）已合并 PR 按作者统计

命令：`gh pr list --repo hbuas-se-2026fall/cs2411-team02-campus-overflow-2- --state merged --limit 500 --json author --jq '.[].author.login'`

| PR 数 | 作者 | 角色 |
|-------|------|------|
| 31 | youngbv | Dev（杨博文） |
| 13 | ty666-lang | Dev（唐颖） |
| 11 | Vespersea | PO（吴超阳） |
| 6 | zyxd336 | SM（张宇轩） |

**合计：61 个 PR 已合并**

---

## （三）每人 Review 次数

命令：逐个 PR 调用 `gh api repos/{owner}/{repo}/pulls/{number}/reviews --jq '.[].user.login'`

| Review 次数 | 评审人 | 角色 |
|-------------|--------|------|
| 17 | zyxd336 | SM（张宇轩） |
| 13 | Vespersea | PO（吴超阳） |
| 11 | youngbv | Dev（杨博文） |

**合计：41 次 Review**

---

## （四）按日期统计提交分布

命令：`git log --no-merges --date=short --pretty=format:'%ad' main`

| 提交数 | 日期 | 对应阶段 |
|--------|------|----------|
| 7 | 2026-10-22 | Sprint 1 问答核心开发 |
| 10 | 2026-10-23 | Sprint 1 + Sprint 2 声誉激励 |
| 9 | 2026-10-27 | Sprint 2 持续开发 |
| 2 | 2026-11-05 | Sprint 2 收尾 |
| 3 | 2026-11-12 | Sprint 3 内容发现 |
| 9 | 2026-11-19 | Sprint 3 开发高峰 |
| 6 | 2026-11-26 | Sprint 3 收尾 |
| 1 | 2026-12-02 | Sprint 4 启动 |
| 8 | 2026-12-03 | Sprint 4 前端与文档 |
| 4 | 2026-12-07 | Sprint 4 修复 |
| 8 | 2026-12-08 | Sprint 4 错误码对齐 + CI 修复 |
| 2 | 2026-12-09 | 文档补充 |
| 2 | 2026-12-10 | 文档补充 |
| 2 | 2026-12-13 | 集成测试修复 |
| 2 | 2026-12-14 | 课程关联修复 |
| 3 | 2026-12-15 | 答辩材料准备 |

---

## （五）PR 明细（main 分支）

| PR # | 合并者 | 来源分支 | 说明 |
|------|--------|----------|------|
| #40 | Vespersea | fix/ask-course-selector | 修复提问页课程选择器 |
| #39 | Vespersea | fix/question-course-association | 修复问题-课程关联 |
| #38 | Vespersea | fix/question-course-association | 同上（第一次尝试） |
| #37 | zyxd336 | feat/admin-reconciliation-panel | 管理员对账面板 |
| #36 | ty666-lang | feat/identity-pages | 身份页面 |
| #35 | zyxd336 | feat/reputation-profile-page | 声誉主页 |
| #34 | zyxd336 | feat/reputation-profile-page | 同上 |
| #33 | zyxd336 | fix/lab4-json-logging | 修复 JSON 日志 |
| #32 | zyxd336 | feat/lab7-quality-gate | 质量门禁 |
| #31 | Vespersea | feat/lab8-monitoring | 监控 |
| #30 | zyxd336 | fix/lab4-json-logging | 修复 JSON 日志 |
| #29 | zyxd336 | main | 同步 |
| #28 | zyxd336 | docs/defense-and-process-evidence | 答辩材料与过程证据 |
| #27 | Vespersea | fix/lab3-endorsement | 修复教师认证 |
| #26 | Vespersea | fix/lab3-context-map | 修复上下文映射 |
| #25 | Vespersea | docs/lab2-interview | 用户访谈文档 |
| #24 | Vespersea | docs/lab2-sprint1-backlog | Sprint 1 Backlog |
| #23 | Vespersea | docs/ddd-sprint0 | DDD 文档 |
| #22 | Vespersea | docs/lab1-branch-protection | 分支保护文档 |
| #21 | zyxd336 | docs/lab1-pr-screenshot | PR 截图 |
| #19 | zyxd336 | docs/lab1-pr-screenshot | PR 截图 |
| #20 | Vespersea | chore/sign-charter-wuchaoyang | 团队章程签署 |
| #18 | ty666-lang | revert-17-zyxd336-patch-1 | 回退 |
| #17 | Vespersea | zyxd336-patch-1 | 补丁 |
| #15 | Vespersea | docs/real-names-and-kanban | 真实姓名与看板 |
| #16 | ty666-lang | feature1 | 特性分支合并 |
| #14 | Vespersea | main | 同步 |
| #13 | youngbv | feature2 | 特性分支合并 |
| #12 | Vespersea | feature2 | 特性分支合并 |
| #11 | Vespersea | feature2 | 特性分支合并 |
| #10 | youngbv | feature2 | 特性分支合并 |
| #9 | Vespersea | feature3 | 特性分支合并 |
| #8 | Vespersea | feature1 | 特性分支合并 |
| #7 | youngbv | feature2 | 特性分支合并 |
| #6 | ty666-lang | feature1 | 特性分支合并 |
| #5 | Vespersea | feature1 | 特性分支合并 |
| #4 | Vespersea | feature3 | 特性分支合并 |
| #3 | Vespersea | feature2 | 特性分支合并 |
| #2 | Vespersea | feature1 | 特性分支合并 |
| #1 | Vespersea | feature1 | 首次 PR |
