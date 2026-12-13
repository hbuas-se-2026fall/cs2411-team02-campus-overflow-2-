-- H2 兼容的 schema（用于集成测试，无需 Docker）
-- 注意：H2 的 MODE=MySQL 支持大部分 MySQL 语法，但保留字和某些函数不同

-- 平台级基础设施表
CREATE TABLE IF NOT EXISTS outbox_event (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    event_id     VARCHAR(64)  NOT NULL,
    event_type   VARCHAR(200) NOT NULL,
    payload      CLOB         NOT NULL,
    occurred_at  TIMESTAMP    NOT NULL,
    created_at   TIMESTAMP    NOT NULL,
    published_at TIMESTAMP    NULL,
    attempts     INT          NOT NULL DEFAULT 0,
    locked_until TIMESTAMP    NULL,
    locked_by    VARCHAR(40)  NULL,
    last_error   VARCHAR(500) NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_outbox_event_id (event_id)
);

CREATE TABLE IF NOT EXISTS processed_event (
    event_id     VARCHAR(64) NOT NULL,
    consumer     VARCHAR(64) NOT NULL,
    processed_at TIMESTAMP   NOT NULL,
    PRIMARY KEY (event_id, consumer)
);

CREATE TABLE IF NOT EXISTS audit_log (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    action      VARCHAR(64)  NOT NULL,
    actor_id    BIGINT       NULL,
    target_type VARCHAR(32)  NULL,
    target_id   VARCHAR(64)  NULL,
    detail      VARCHAR(500) NULL,
    created_at  TIMESTAMP    NOT NULL,
    PRIMARY KEY (id)
);

-- Q&A 上下文表
CREATE TABLE IF NOT EXISTS qa_question (
    id                 BIGINT       NOT NULL AUTO_INCREMENT,
    author_id          BIGINT       NOT NULL,
    course_id          BIGINT       NULL,
    title              VARCHAR(150) NOT NULL,
    body               CLOB         NOT NULL,
    accepted_answer_id BIGINT       NULL,
    score              INT          NOT NULL DEFAULT 0,
    answer_count       INT          NOT NULL DEFAULT 0,
    view_count         INT          NOT NULL DEFAULT 0,
    created_at         TIMESTAMP    NOT NULL,
    updated_at         TIMESTAMP    NOT NULL,
    deleted_at         TIMESTAMP    NULL,
    version            BIGINT       NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS qa_question_tag (
    question_id BIGINT      NOT NULL,
    tag         VARCHAR(30) NOT NULL,
    PRIMARY KEY (question_id, tag)
);

CREATE TABLE IF NOT EXISTS qa_tag (
    name           VARCHAR(30) NOT NULL,
    question_count INT         NOT NULL DEFAULT 0,
    PRIMARY KEY (name)
);

CREATE TABLE IF NOT EXISTS qa_answer (
    id          BIGINT      NOT NULL AUTO_INCREMENT,
    question_id BIGINT      NOT NULL,
    author_id   BIGINT      NOT NULL,
    body        CLOB        NOT NULL,
    score       INT         NOT NULL DEFAULT 0,
    endorsed_by BIGINT      NULL,
    created_at  TIMESTAMP   NOT NULL,
    updated_at  TIMESTAMP   NOT NULL,
    deleted_at  TIMESTAMP   NULL,
    version     BIGINT      NOT NULL DEFAULT 0,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS qa_comment (
    id          BIGINT       NOT NULL AUTO_INCREMENT,
    target_type VARCHAR(16)  NOT NULL,
    target_id   BIGINT       NOT NULL,
    question_id BIGINT       NOT NULL,
    author_id   BIGINT       NOT NULL,
    parent_id   BIGINT       NULL,
    body        VARCHAR(600) NOT NULL,
    created_at  TIMESTAMP    NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE IF NOT EXISTS qa_vote (
    id          BIGINT      NOT NULL AUTO_INCREMENT,
    voter_id    BIGINT      NOT NULL,
    target_type VARCHAR(16) NOT NULL,
    target_id   BIGINT      NOT NULL,
    vote_value  INT         NOT NULL,
    updated_at  TIMESTAMP   NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_vote (voter_id, target_type, target_id)
);

-- Identity 上下文表（由 JPA 实体自动创建，这里只确保存在）
CREATE TABLE IF NOT EXISTS id_user (
    id           BIGINT       NOT NULL AUTO_INCREMENT,
    username     VARCHAR(50)  NOT NULL,
    display_name VARCHAR(100) NOT NULL,
    email        VARCHAR(100) NOT NULL,
    password_hash VARCHAR(100) NOT NULL,
    college      VARCHAR(100) NULL,
    class_name   VARCHAR(100) NULL,
    role         VARCHAR(20)  NOT NULL DEFAULT 'STUDENT',
    created_at   TIMESTAMP    NOT NULL,
    updated_at   TIMESTAMP    NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_user_username (username),
    UNIQUE KEY uk_user_email (email)
);

-- Reputation 上下文表
CREATE TABLE IF NOT EXISTS rep_reputation_account (
    id            BIGINT      NOT NULL AUTO_INCREMENT,
    user_id       BIGINT      NOT NULL,
    points        INT         NOT NULL DEFAULT 0,
    frozen_points INT         NOT NULL DEFAULT 0,
    created_at    TIMESTAMP   NOT NULL,
    updated_at    TIMESTAMP   NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_rep_user (user_id)
);

CREATE TABLE IF NOT EXISTS rep_badge (
    id         BIGINT      NOT NULL AUTO_INCREMENT,
    user_id    BIGINT      NOT NULL,
    code       VARCHAR(50) NOT NULL,
    granted_at TIMESTAMP   NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_badge_user_code (user_id, code)
);

-- Discovery 上下文表
CREATE TABLE IF NOT EXISTS dis_search_index (
    id          BIGINT      NOT NULL AUTO_INCREMENT,
    question_id BIGINT      NOT NULL,
    title       VARCHAR(150) NOT NULL,
    body        CLOB        NOT NULL,
    tags        VARCHAR(500) NULL,
    accepted    BOOLEAN     NOT NULL DEFAULT FALSE,
    created_at  TIMESTAMP   NOT NULL,
    updated_at  TIMESTAMP   NOT NULL,
    PRIMARY KEY (id),
    UNIQUE KEY uk_search_question (question_id)
);

CREATE TABLE IF NOT EXISTS dis_notification (
    id         BIGINT      NOT NULL AUTO_INCREMENT,
    user_id    BIGINT      NOT NULL,
    type       VARCHAR(50) NOT NULL,
    title      VARCHAR(200) NOT NULL,
    content    CLOB        NULL,
    read       BOOLEAN     NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP   NOT NULL,
    PRIMARY KEY (id)
);
