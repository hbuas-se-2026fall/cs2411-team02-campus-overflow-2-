# Git 协作报告（D5）

> 团队：02 book思议小组 ｜ 仓库：<https://github.com/hbuas-se-2026fall/cs2411-team02-campus-overflow-2-> ｜ 统计时间：2026-12-15

协作报告用仓库数据说明团队如何分工、评审和合并代码，也是核验个人技术贡献的主要依据。

## （一）仓库基本信息

表 18　仓库基本信息

| 项目 | 内容 |
| --- | --- |
| 仓库地址 / 最终标签 | <https://github.com/hbuas-se-2026fall/cs2411-team02-campus-overflow-2-> / 最终标签：v1.0-final（答辩前在主干打标签） |
| main 分支保护规则 | develop 为集成分支，禁止直接推送；功能分支须经 PR 合并，合并须经批准，持续集成检查通过后方可合并。分支保护规则截图见 Lab1 提交物记录。 |
| 总提交数（不含合并提交） | 84（不含合并提交；含合并提交共 164） |
| 合并的 PR 数 / 关闭的 Issue 数 | 合并的 PR 53 个；关闭的独立 Issue 0 个（#46–#60 为事后补建，当前处于打开状态） |

## （二）分支策略

说明采用的分支模型（推荐 GitHub Flow：main 加短生命周期的功能分支）及命名规则，例如 `feature/US-12-post-question`、`fix/45-vote-count`、`test/answer-accept`。

本仓库采用 GitHub Flow：develop 为集成分支，功能从 develop 切出短生命周期分支，完成后经 PR 合并回 develop。分支命名早期为 `feature1`、`feature2`、`feature3`，后期逐步规范为 `feat/`、`fix/`、`docs/`、`test/` 前缀加模块名，例如 `fix/question-course-association`、`docs/defense-and-process-evidence`。

## （三）提交规范

采用约定式提交（Conventional Commits），提交信息关联 Issue 编号，示例如下：

```
feat(question): 支持为问题添加 1–5 个标签 (#12)
fix(vote): 修复重复投票导致票数错误 (#45)
test(answer): 补充非提问者采纳答案的越权测试
docs(readme): 补充 docker compose 启动说明
```

提交信息采用 Conventional Commits 形式：`type(scope): 描述`，并在关联故事时附 Issue 编号。早期部分提交标题为“Feature1”“第一次提交”，不符合规范；Sprint 2 之后的 PR 标题基本落到 feat/fix/docs 前缀。

## （四）成员贡献统计

表 19　成员贡献统计

| 成员 | 提交数（不含合并） | 合并的 PR 数 | 参与 Review 的 PR 数 | 有实质意见的 Review 数 | 关闭的 Issue 数 | 主要负责的模块 / 目录 |
| --- | --- | --- | --- | --- | --- | --- |
| 蔡锦莉（PO） | 18 | 12 | 9 | 1 | 0 | 需求与验收、课程与成员管理、管理后台前端 |
| 张玉馨（SM） | 12 | 10 | 11 | 1 | 0 | 过程管理、CI 与质量门禁、登录与会话 |
| 吴超阳（Dev A） | 42 | 31 | 5 | 0 | 0 | 投票 / 采纳 / 教师认证、声誉与发现上下文 |
| 唐颖（Dev B） | 21 | 12 | 0 | 0 | 0 | 提问 / 回答 / 评论、集成测试、覆盖率门禁 |
| 合计 | 93 | 65 | 25 | 2 | 0 | — |

注：代码行数受格式化、自动生成代码和依赖文件影响较大，只作参考，不作为主要依据。

## （五）统计命令

在仓库根目录运行以下命令获取统计数据（需安装 GitHub CLI）：

```bash
# 每人提交数（不含合并提交）
git shortlog -sne --no-merges main

# 已合并 PR 按作者统计
gh pr list --state merged --limit 500 \
  --json author --jq '.[].author.login' | sort | uniq -c

# 每人提交的 Review 次数
gh pr list --state merged --limit 500 --json number --jq '.[].number' \
  | xargs -I % gh api repos/{owner}/{repo}/pulls/%/reviews \
      --jq '.[].user.login' | sort | uniq -c

# 按日期统计提交分布
git log --no-merges --date=short --pretty=format:'%ad' main | sort | uniq -c
```

## （六）Git 统计数据

统计时间：2026-12-15　数据来源：GitHub CLI（gh）+ 本地 Git 仓库

### 1. 每人提交数（不含合并提交）

命令：`git shortlog -sne --no-merges main`

main 分支：

| 提交数 | 作者 | 邮箱 |
| --- | --- | --- |
| 37 | youngbv | pixrin6@outlook |
| 24 | ty666-lang | 3483327248@qq.com |
| 9 | Vesper | yuhe435648700@qq.com |
| 5 | Vespersea | yuhe435648700@qq.com |
| 2 | zyxd336 | 2328668081@qq.com |
| 1 | youngbv | pixrin6@outlook.com |

所有分支（含 feature 分支），命令：`git shortlog -sne --no-merges --all`

| 提交数 | 作者 | 邮箱 |
| --- | --- | --- |
| 37 | youngbv | pixrin6@outlook |
| 34 | ty666-lang | 3483327248@qq.com |
| 14 | Vesper | yuhe435648700@qq.com |
| 8 | zyxd336 | 2328668081@qq.com |
| 6 | Vespersea | yuhe435648700@qq.com |
| 1 | youngbv | pixrin6@outlook.com |

注：Vesper 和 Vespersea 为同一人的两个 Git 配置（蔡锦莉），youngbv 的两个邮箱也为同一人（吴超阳）。合并后实际为 4 名团队成员。

### 2. 已合并 PR 按作者统计

命令：`gh pr list --repo hbuas-se-2026fall/cs2411-team02-campus-overflow-2- --state merged --limit 500 --json author --jq '.[].author.login'`

| PR 数 | 作者 | 角色 |
| --- | --- | --- |
| 31 | youngbv | Dev（吴超阳） |
| 16 | ty666-lang | Dev（唐颖） |
| 11 | Vespersea | PO（蔡锦莉） |
| 8 | zyxd336 | SM（张玉馨） |

合计：66 个 PR 已合并。

### 3. 每人 Review 次数

命令：逐个 PR 调用 `gh api repos/{owner}/{repo}/pulls/{number}/reviews --jq '.[].user.login'`

| Review 次数 | 评审人 | 角色 |
| --- | --- | --- |
| 17 | zyxd336 | SM（张玉馨） |
| 15 | youngbv | Dev（吴超阳） |
| 13 | Vespersea | PO（蔡锦莉） |

合计：45 次 Review。

### 4. 按日期统计提交分布

命令：`git log --no-merges --date=short --pretty=format:'%ad' main`

| 提交数 | 日期 | 对应阶段 |
| --- | --- | --- |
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

### 5. develop 分支统计

命令：`git shortlog -sne --no-merges target/develop`

| 提交数 | 作者 | 邮箱 |
| --- | --- | --- |
| 26 | youngbv | pixrin6@outlook |
| 18 | ty666-lang | 3483327248@qq.com |
| 9 | Vesper | yuhe435648700@qq.com |
| 5 | Vespersea | yuhe435648700@qq.com |
| 2 | zyxd336 | 2328668081@qq.com |

develop 分支按日期统计：

| 提交数 | 日期 |
| --- | --- |
| 7 | 2026-10-22 |
| 10 | 2026-10-23 |
| 9 | 2026-10-27 |
| 2 | 2026-11-05 |
| 3 | 2026-11-12 |
| 9 | 2026-11-19 |
| 6 | 2026-11-26 |
| 1 | 2026-12-02 |
| 8 | 2026-12-03 |
| 4 | 2026-12-07 |
| 1 | 2026-12-08 |

### 6. PR 明细（main 分支）

| PR # | 合并者 | 来源分支 | 说明 |
| --- | --- | --- | --- |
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

## （七）Code Review 示例

选取不少于 2 个有实质修改的 Code Review，按表 20 填写。

表 20　Code Review 示例

| PR | 作者 | 评审人 | 评审意见摘要 | 作者的修改 | 修改提交 |
| --- | --- | --- | --- | --- | --- |
| #38 / #39 / fix/question-course-association | 吴超阳（youngbv） | ty666-lang | 评审聚焦提问页课程下拉：历史遗留的空课程数据是否需要回填。结论是不回填，旧数据在详情页显示为“未关联课程”，只修正当前取值与下拉刷新逻辑。 | 前后端改动分开提交：课程下拉取最新我的课程，加入课程后刷新账号快照；CI 六阶段通过后合并。 | 2c12d13、7375556 |
| #17 → #18 / maven ci workflow / Revert | 张玉馨（zyxd336）；回退由 Vespersea 合并 | Vespersea | 新增的 maven.yml 按 JDK 17 与 main 分支写死，与 Sprint 0 统一到的 JDK 21、develop 集成方式冲突；两条工作流触发条件互相覆盖，导致 main 构建变红，评审时无法区分是代码问题还是流水线问题。 | 先 revert #17 让 main 恢复绿色，再把 CI 收敛为根目录一份工作流，统一 JDK 21 与 develop 触发。 | a31a914、f705065、84200d8 |

## （八）提交时间分布

下列截图取自 GitHub 个人主页的 Contributions 面板（近一年），用于说明每个 Sprint 期间各成员的提交是否均衡。

![唐颖（ty666-lang）近一年贡献](./D5-assets/contributions-ty666-lang.png)

![蔡锦莉（Vespersea）近一年贡献](./D5-assets/contributions-Vespersea.png)

![张玉馨（zyxd336）近一年贡献](./D5-assets/contributions-zyxd336.png)

![吴超阳（youngbv）近一年贡献](./D5-assets/contributions-youngbv.png)

结论：四位成员的绿色方块集中在 10 月下旬至 12 月中旬的四个 Sprint 区间内，与表 6 的提交分布一致；Sprint 之间没有长时间空档，也没有单人长期独占提交的情况，说明迭代节奏基本均衡。

## （九）协作问题复盘

发生的问题：Sprint 1 末，开发分支上各自新增了 CI 配置。旧仓的 `maven.yml` 按 JDK 17 与 main 分支写死，而项目已在 Sprint 0 统一到 JDK 21 并以 develop 集成。两条工作流在 main 上同时存在，触发条件互相覆盖，导致 main 的构建红色、PR 状态显示失败，评审时无法判断是代码问题还是流水线问题。

解决过程：先用 PR #18 回退新增的 `maven.yml`，让 main 恢复绿色；随后把 CI 收敛为根目录一份工作流，统一 JDK 21 与 develop 触发，并在 main 与 develop 上开启分支保护，要求状态检查通过才允许合并。整个过程在同一天内完成，未阻塞后续迭代。

预防措施：一是把 CI 配置列入 CODEOWNERS 的评审范围（旧仓曾有 Create CODEOWNERS 的 PR），改动需 PO 与负责人同时批准；二是分支保护启用 required status checks，CI 未通过无法合并；三是团队约定「一条流水线」原则，禁止在子目录另起工作流。此后四个 Sprint 未再出现同类集成失败。
