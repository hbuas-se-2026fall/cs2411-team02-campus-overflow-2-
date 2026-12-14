# 设计文档

## 架构图

CampusOverflow 采用**模块化单体（Modular Monolith）+ 六边形分层（Hexagonal Architecture）**。

```
┌─────────────────────────────────────────────────────────┐
│                      Frontend (React 18)                 │
│                  TypeScript + Vite + Tailwind            │
└─────────────────────────┬───────────────────────────────┘
                          │ HTTP / REST
┌─────────────────────────▼───────────────────────────────┐
│                   Interfaces (REST Controllers)          │
│              GlobalExceptionHandler (RFC 9457)           │
├─────────────────────────────────────────────────────────┤
│                  Application (Use Cases)                 │
│         Command Services / Query Services / Projectors   │
├─────────────────────────────────────────────────────────┤
│                    Domain (Aggregates)                   │
│         Entities / Value Objects / Domain Events         │
│         Domain Services / Repository Interfaces          │
├─────────────────────────────────────────────────────────┤
│               Infrastructure (Adapters)                  │
│         JPA Repositories / Redis / JDBC / Outbox         │
└─────────────────────────────────────────────────────────┘
```

### 四个限界上下文

| 上下文 | 职责 | Maven 模块 |
|--------|------|-----------|
| Identity | 注册/登录、校园身份认证、角色、课程 | co-identity |
| Q&A | 问题、回答、评论、投票、采纳、教师认证 | co-qa |
| Reputation | 声誉账本、计分、每日上限、徽章、悬赏、排行榜 | co-reputation |
| Discovery | 搜索投影、中文全文检索、相关推荐、通知 | co-discovery |

### 跨上下文通信

- 仅通过 `*-api` 模块发布语言或集成事件通信
- 事务性发件箱（Outbox Pattern）保证最终一致性
- 幂等消费（processed_event 表去重）

## ER 图

核心实体关系：

```
User (用户) ──┬── Question (问题) ──┬── Answer (回答)
              │                     ├── Comment (评论)
              │                     └── Vote (投票)
              │
              ├── ReputationAccount (声誉账户)
              ├── Badge (徽章)
              ├── Notification (通知)
              └── CourseMember (课程成员) ── Course (课程)
```

## ADR（架构决策记录）

详见 `docs/adr/` 目录：

| 编号 | 标题 | 状态 |
|------|------|------|
| ADR-001 | 模块化单体与六边形分层 | 已采纳 |
| ADR-002 | 包结构规范 | 已采纳 |
| ADR-003 | 事务性发件箱 | 已采纳 |
| ADR-004 | 声誉账本设计 | 已采纳 |
| ADR-007 | 软删除与持久化分离 | 已采纳 |
| ADR-009 | 投票每日上限 | 已采纳 |

## 接口文档

- OpenAPI / Swagger UI: `http://localhost:8080/swagger-ui.html`
- Postman Collection: `docs/postman/`
