# 端到端测试

## 概述

端到端测试覆盖完整用户链路，验证从前端到后端到数据库的全流程。

## 测试方式

### 1. Spring Boot 集成测试（后端）

位置：`backend/co-bootstrap/src/test/java/com/campusoverflow/`

| 测试类 | 说明 | 依赖 |
|--------|------|------|
| `CampusOverflowFlowIT` | 完整业务链路（MySQL + Redis） | Docker 容器 |
| `CampusOverflowFlowH2IT` | 完整业务链路（H2 内存数据库） | 无外部依赖 |

覆盖场景：
- 注册 → 登录 → 提问 → 回答 → 采纳 → 声誉结算 → 搜索命中 → 收到通知
- 不能给自己的内容投票（QA-1015）
- 未登录不能提问、缺少 CSRF 令牌被拒绝

### 2. 运行方式

```bash
# 启动依赖容器
cd deploy
docker compose up -d mysql redis

# 运行集成测试（MySQL + Redis）
cd ../backend
mvn -B test -pl co-bootstrap -Dtest=CampusOverflowFlowIT

# 运行 H2 集成测试（无需 Docker）
mvn -B test -pl co-bootstrap -Dtest=CampusOverflowFlowH2IT
```

## CI 集成

GitHub Actions 自动运行集成测试，见 `.github/workflows/ci.yml`。
