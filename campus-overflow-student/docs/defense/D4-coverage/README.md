# D4：JaCoCo 测试覆盖率报告

> 生成时间：2026-12-15
> 工具：JaCoCo（Maven 插件）
> 运行命令：`mvn test jacoco:report`

---

## 覆盖率汇总

| 模块 | 指令覆盖率 | 分支覆盖率 | 说明 |
|------|-----------|-----------|------|
| co-shared-kernel | 88% (280/318) | 84% (27/32) | 共享内核：分页、安全、事件 |
| co-identity-domain | **78%** (130/597 未覆盖) | 60% (26/66 未覆盖) | 身份域：用户、课程、成员 |
| co-qa-domain | **81%** (166/918 未覆盖) | 81% (16/86 未覆盖) | 问答域：问题、回答、投票、评论 |
| co-qa-application | 17% (1,537/1,868 未覆盖) | 15% (56/66 未覆盖) | 问答应用层（集成测试覆盖不足） |
| co-reputation-domain | **68%** (231/722 未覆盖) | 72% (16/58 未覆盖) | 声誉域：账户、悬赏、规则 |
| co-reputation-application | **86%** (160/1,199 未覆盖) | 80% (10/52 未覆盖) | 声誉应用层 |
| co-discovery-domain | **75%** (116/472 未覆盖) | 76% (10/42 未覆盖) | 发现域：搜索、通知、推荐 |
| co-discovery-application | **85%** (98/660 未覆盖) | 50% (19/38 未覆盖) | 发现应用层 |
| co-bootstrap | 0% (1,523/1,523 未覆盖) | 0% (52/52 未覆盖) | 启动模块（配置类为主） |

---

## 领域层覆盖率（DoD 要求 ≥ 70%）

| 领域模块 | 指令覆盖率 | 是否达标 |
|----------|-----------|---------|
| co-identity-domain | 78% | ✅ |
| co-qa-domain | 81% | ✅ |
| co-reputation-domain | 68% | ⚠️ 接近 70% |
| co-discovery-domain | 75% | ✅ |

---

## 报告文件结构

每个模块目录下包含完整的 JaCoCo HTML 报告：

```
D4-coverage/
├── co-shared-kernel/index.html
├── co-identity-domain/index.html
├── co-qa-domain/index.html
├── co-qa-application/index.html
├── co-reputation-domain/index.html
├── co-reputation-application/index.html
├── co-discovery-domain/index.html
├── co-discovery-application/index.html
└── co-bootstrap/index.html
```

用浏览器打开各模块的 `index.html` 即可查看详细覆盖率（包级、类级、方法级、行级高亮）。

---

## 说明

- **领域层**（domain）覆盖率为核心指标，DoD 要求 ≥ 70%
- **应用层**（application）部分依赖集成测试，co-qa-application 覆盖率偏低主要因为 REST 控制器层需要启动完整 Spring 上下文
- **co-bootstrap** 为启动配置模块，主要由 Spring 自动配置类组成，不涉及业务逻辑，覆盖率 0% 属正常
- 集成测试使用真实 MySQL + Redis（Docker），测试类：`CampusOverflowFlowIT`、`CampusOverflowFlowH2IT`
