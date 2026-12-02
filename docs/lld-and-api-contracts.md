# Low-Level Design (LLD) and REST API Contracts – NexSpend AI

## 1. Introduction

This document describes the proposed Low-Level Design of NexSpend AI.

It defines the internal responsibilities of application modules, API endpoints, request and response structures, validation rules, and database interactions.

The design follows a modular backend architecture with PostgreSQL as the primary database.

**Architecture Status:** Proposed Future Design (TO-BE).

These API contracts describe a proposed backend and are not claims about APIs already implemented in the published mobile application.

---

## 2. Backend Module Design

The proposed backend is divided into logical modules.

### 2.1 Authentication Module

Responsibilities:

- Verify authenticated users.
- Validate access tokens.
- Enforce user identity and authorization.
- Protect financial data endpoints.

### 2.2 User Module

Responsibilities:

- Retrieve user profile information.
- Update user preferences.
- Manage account-related information.

### 2.3 Transaction Module

Responsibilities:

- Create income and expense records.
- Retrieve transaction history.
- Update transaction details.
- Delete transactions.
- Filter transactions by category and date.

### 2.4 Budget Module

Responsibilities:

- Create monthly budgets.
- Update budget limits.
- Retrieve budget utilization.
- Calculate remaining budget.

### 2.5 Savings Goal Module

Responsibilities:

- Create savings goals.
- Update target amounts.
- Track current savings.
- Calculate goal completion percentage.

### 2.6 Analytics Module

Responsibilities:

- Calculate total income.
- Calculate total expenses.
- Generate monthly summaries.
- Analyze category-wise spending.
- Calculate savings rates.

---

## 3. Proposed REST API Design

Base URL:

`https://api.example.com/api/v1`

The domain above is a placeholder for the proposed backend.

### 3.1 User APIs

| Method | Endpoint | Description |
|---|---|---|
| GET | /users/me | Retrieve user profile |
| PUT | /users/me | Update user profile |

### 3.2 Transaction APIs

| Method | Endpoint | Description |
|---|---|---|
| POST | /transactions | Create transaction |
| GET | /transactions | Retrieve transactions |
| GET | /transactions/{id} | Retrieve a transaction |
| PUT | /transactions/{id} | Update transaction |
| DELETE | /transactions/{id} | Delete transaction |

### 3.3 Budget APIs

| Method | Endpoint | Description |
|---|---|---|
| POST | /budgets | Create budget |
| GET | /budgets | Retrieve budgets |
| GET | /budgets/{id} | Retrieve budget |
| PUT | /budgets/{id} | Update budget |
| DELETE | /budgets/{id} | Delete budget |

### 3.4 Savings Goal APIs

| Method | Endpoint | Description |
|---|---|---|
| POST | /savings-goals | Create savings goal |
| GET | /savings-goals | Retrieve savings goals |
| PUT | /savings-goals/{id} | Update savings goal |
| DELETE | /savings-goals/{id} | Delete savings goal |

### 3.5 Analytics APIs

| Method | Endpoint | Description |
|---|---|---|
| GET | /analytics/summary | Retrieve financial summary |
| GET | /analytics/monthly | Retrieve monthly analytics |
| GET | /analytics/categories | Retrieve category-wise analytics |

---

## 4. Transaction API – Detailed Design

### Create Transaction

**Endpoint:**

`POST /api/v1/transactions`

**Purpose:**

Create a new income or expense record.

**Headers:**

```http
Authorization: Bearer <access_token>
Content-Type: application/json
Idempotency-Key: <unique-request-key>
```

**Request Body:**

```json
{
  "type": "EXPENSE",
  "amount": 500.00,
  "category_id": "category-uuid",
  "description": "Food expenses",
  "transaction_date": "2026-12-02"
}
```

**Validation Rules:**

- Transaction type must be INCOME or EXPENSE.
- Amount must be greater than zero.
- Category must exist and be accessible to the user.
- Transaction date must be valid.
- Description must satisfy the configured length limit.
- User identity must come from the verified authentication context.

**Successful Response: HTTP 201 Created**

```json
{
  "success": true,
  "message": "Transaction created successfully",
  "data": {
    "id": "transaction-uuid",
    "type": "EXPENSE",
    "amount": 500.00,
    "description": "Food expenses",
    "transaction_date": "2026-12-02"
  }
}
```

### Retrieve Transactions

**Endpoint:**

`GET /api/v1/transactions?page=1&limit=20`

**Purpose:**

Retrieve paginated transactions belonging to the authenticated user.

**Successful Response: HTTP 200 OK**

```json
{
  "success": true,
  "data": [
    {
      "id": "transaction-uuid",
      "type": "EXPENSE",
      "amount": 500.00,
      "description": "Food expenses",
      "transaction_date": "2026-12-02"
    }
  ],
  "pagination": {
    "page": 1,
    "limit": 20,
    "total": 1
  }
}
```

---

## 5. Budget API – Detailed Design

### Create Budget

**Endpoint:**

`POST /api/v1/budgets`

**Request Body:**

```json
{
  "category_id": "category-uuid",
  "monthly_limit": 5000.00,
  "month": 12,
  "year": 2026
}
```

**Validation Rules:**

- Monthly limit must be greater than zero.
- Month must be between 1 and 12.
- Year must be valid.
- Category must be accessible to the authenticated user.

**Successful Response: HTTP 201 Created**

```json
{
  "success": true,
  "message": "Budget created successfully",
  "data": {
    "id": "budget-uuid",
    "monthly_limit": 5000.00,
    "month": 12,
    "year": 2026
  }
}
```

---

## 6. Savings Goal API – Detailed Design

### Create Savings Goal

**Endpoint:**

`POST /api/v1/savings-goals`

**Request Body:**

```json
{
  "title": "New Laptop",
  "target_amount": 60000.00,
  "current_amount": 10000.00,
  "target_date": "2027-06-30"
}
```

**Successful Response: HTTP 201 Created**

```json
{
  "success": true,
  "message": "Savings goal created successfully",
  "data": {
    "id": "goal-uuid",
    "title": "New Laptop",
    "target_amount": 60000.00,
    "current_amount": 10000.00,
    "completion_percentage": 16.67
  }
}
```

---

## 7. Analytics API – Detailed Design

### Retrieve Financial Summary

**Endpoint:**

`GET /api/v1/analytics/summary?month=12&year=2026`

**Purpose:**

Retrieve the financial summary for the authenticated user.

**Successful Response: HTTP 200 OK**

```json
{
  "success": true,
  "data": {
    "total_income": 25000.00,
    "total_expenses": 12000.00,
    "remaining_balance": 13000.00,
    "savings_rate": 52.00,
    "currency": "INR"
  }
}
```

The figures above are illustrative examples, not actual user financial data.

---

## 8. Standard HTTP Status Codes

| Status Code | Meaning |
|---|---|
| 200 | Request successful |
| 201 | Resource created |
| 204 | Resource deleted successfully |
| 400 | Invalid request |
| 401 | Authentication required |
| 403 | Access denied |
| 404 | Resource not found |
| 409 | Conflict or duplicate operation |
| 422 | Validation failed |
| 429 | Too many requests |
| 500 | Internal server error |
| 503 | Service temporarily unavailable |

---

## 9. Error Response Structure

All APIs should follow a consistent error response format.

Example:

```json
{
  "success": false,
  "error": {
    "code": "VALIDATION_ERROR",
    "message": "Amount must be greater than zero"
  }
}
```

Sensitive implementation details and internal database errors should never be exposed to clients.

---

## 10. Database Interaction Design

The Transaction Service interacts with PostgreSQL.

For a transaction creation request:

1. Authenticate the request.
2. Extract the authenticated user ID.
3. Validate the transaction payload.
4. Verify category ownership or accessibility.
5. Check the idempotency key.
6. Insert the transaction using a parameterized SQL query.
7. Commit the database transaction.
8. Return the created transaction.

All database queries must enforce user-level data isolation.

---

## 11. Idempotency Design

Financial transaction APIs should prevent duplicate writes when clients retry requests.

The proposed design uses an idempotency key.

Example:

A mobile client sends a transaction creation request, but the network fails before it receives the response.

If the client retries using the same idempotency key, the backend should return the original result instead of creating another transaction.

The idempotency key must be stored and checked with an appropriate uniqueness constraint and transaction strategy.

---

## 12. API Security

The proposed API architecture should enforce:

- Authentication on protected endpoints.
- Authorization for every user-owned resource.
- HTTPS communication.
- Input validation.
- Parameterized SQL queries.
- Rate limiting.
- Secure error handling.
- Request size limits.
- Audit logging for important operations.

The user ID must be derived from verified authentication credentials rather than blindly accepted from request payloads.

---

## 13. LLD Summary

This document defines the logical backend modules and proposed REST API contracts for NexSpend AI.

The design establishes clear responsibilities for transactions, budgets, savings goals, analytics, and user management.

It also introduces consistent API responses, validation rules, authentication checks, and idempotency to support a reliable financial application.

**Design Status: Proposed Low-Level Design (TO-BE).**
