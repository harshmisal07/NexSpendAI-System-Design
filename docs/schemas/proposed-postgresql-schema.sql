-- =====================================================
-- NexSpend AI
-- Proposed PostgreSQL Database Schema
-- Architecture: TO-BE
-- =====================================================

-- 1. USERS TABLE
-- Stores application user profiles.

CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    auth_subject VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,

    full_name VARCHAR(150),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- 2. CATEGORIES TABLE
-- Stores user-specific income and expense categories.

CREATE TABLE categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    name VARCHAR(100) NOT NULL,

    type VARCHAR(20) NOT NULL
        CHECK (type IN ('INCOME', 'EXPENSE')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_categories_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT uq_category_user_id
        UNIQUE (id, user_id),

    CONSTRAINT uq_category_name_per_user
        UNIQUE (user_id, name, type)
);


-- 3. TRANSACTIONS TABLE
-- Stores income and expense records.

CREATE TABLE transactions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,
    category_id UUID NOT NULL,

    type VARCHAR(20) NOT NULL
        CHECK (type IN ('INCOME', 'EXPENSE')),

    amount NUMERIC(14, 2) NOT NULL
        CHECK (amount > 0),

    description VARCHAR(500),

    transaction_date DATE NOT NULL,

    currency CHAR(3) NOT NULL DEFAULT 'INR',

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_transactions_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_transactions_category
        FOREIGN KEY (category_id, user_id)
        REFERENCES categories(id, user_id)
);


-- 4. BUDGETS TABLE
-- Stores monthly category-wise budgets.

CREATE TABLE budgets (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,
    category_id UUID NOT NULL,

    monthly_limit NUMERIC(14, 2) NOT NULL
        CHECK (monthly_limit > 0),

    month SMALLINT NOT NULL
        CHECK (month BETWEEN 1 AND 12),

    year SMALLINT NOT NULL
        CHECK (year BETWEEN 2000 AND 2200),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_budgets_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_budgets_category
        FOREIGN KEY (category_id, user_id)
        REFERENCES categories(id, user_id),

    CONSTRAINT uq_user_category_month_budget
        UNIQUE (user_id, category_id, month, year)
);


-- 5. SAVINGS GOALS TABLE
-- Stores user savings targets.

CREATE TABLE savings_goals (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    title VARCHAR(150) NOT NULL,

    target_amount NUMERIC(14, 2) NOT NULL
        CHECK (target_amount > 0),

    current_amount NUMERIC(14, 2) NOT NULL DEFAULT 0
        CHECK (current_amount >= 0),

    target_date DATE,

    status VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
        CHECK (status IN ('ACTIVE', 'COMPLETED', 'CANCELLED')),

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_savings_goals_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);


-- 6. NOTIFICATIONS TABLE
-- Stores user notification records.

CREATE TABLE notifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    title VARCHAR(200) NOT NULL,
    message TEXT NOT NULL,

    is_read BOOLEAN NOT NULL DEFAULT FALSE,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_notifications_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE
);


-- 7. IDEMPOTENCY KEYS TABLE
-- Prevents duplicate transaction creation during retries.

CREATE TABLE idempotency_keys (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),

    user_id UUID NOT NULL,

    idempotency_key VARCHAR(255) NOT NULL,
    request_hash VARCHAR(64) NOT NULL,

    response_status INTEGER,
    response_body JSONB,

    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMPTZ NOT NULL,

    CONSTRAINT fk_idempotency_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE CASCADE,

    CONSTRAINT uq_user_idempotency_key
        UNIQUE (user_id, idempotency_key)
);


-- =====================================================
-- INDEXES
-- =====================================================

-- User transaction history.
CREATE INDEX idx_transactions_user_date
ON transactions(user_id, transaction_date DESC, id DESC);


-- Category-wise transaction queries.
CREATE INDEX idx_transactions_category
ON transactions(user_id, category_id);


-- Income and expense filtering.
CREATE INDEX idx_transactions_user_type
ON transactions(user_id, type);


-- Budget lookup.
CREATE INDEX idx_budgets_user_period
ON budgets(user_id, year, month);


-- Savings goal lookup.
CREATE INDEX idx_savings_goals_user_status
ON savings_goals(user_id, status);


-- Unread notification lookup.
CREATE INDEX idx_notifications_unread
ON notifications(user_id, created_at DESC)
WHERE is_read = FALSE;


-- Expired idempotency record cleanup.
CREATE INDEX idx_idempotency_expiry
ON idempotency_keys(expires_at);


-- =====================================================
-- END OF PROPOSED DATABASE SCHEMA
-- =====================================================
