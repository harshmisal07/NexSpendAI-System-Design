# NexSpend AI - Complete System Design Case Study


---


## README.md

# NexSpend AI – System Design & Scalability Case Study

A practical System Design case study based on NexSpend AI, an existing mobile expense-tracking application.

This repository documents the current application architecture, identifies potential scalability challenges, and proposes a future architecture designed for improved performance, reliability, and maintainability.

> **Important:** This repository is a System Design case study. It distinguishes the verified existing implementation (AS-IS) from proposed architectural improvements (TO-BE).

## Project Overview

NexSpend AI is a mobile expense-tracking application that helps users manage their personal finances.

This case study explores how its architecture can evolve as the application grows.

### Technology Stack

| Area | Technology |
|---|---|
| Mobile Application | React Native |
| Framework | Expo |
| Programming Language | JavaScript |
| Current Local Storage | AsyncStorage |
| Proposed Primary Database | PostgreSQL |
| Authentication | Existing Authentication Service |
| API Design | REST |
| Architecture Diagrams | Mermaid |
| Documentation | Markdown |

## Architecture Scope

### AS-IS: Current Architecture

The reviewed implementation follows a client-centric, local-first architecture.

- React Native mobile application.
- AsyncStorage for core application data.
- Local analytics processing.
- Existing authentication service.
- PostgreSQL-backed cloud backup snapshots.

### TO-BE: Proposed Architecture

The proposed architecture explores:

- Load Balancer.
- API Gateway.
- Logical backend service modules.
- PostgreSQL as the primary database.
- Redis caching.
- Message Queue.
- Background Workers.
- Reliable synchronization and idempotent APIs.

These proposed components are not claimed to be deployed in the current application.

## Repository Structure

```text
NexSpendAI-System-Design/
│
├── README.md
│
├── docs/
│   ├── current-state-review.md
│   ├── hld-and-flows.md
│   ├── lld-and-api-contracts.md
│   ├── security-and-reliability.md
│   └── interview-walkthrough.md
│
├── diagrams/
│   ├── current-architecture.mmd
│   └── proposed-architecture.mmd
│
├── schemas/
│   └── proposed-postgresql-schema.sql
│
├── decisions/
│   ├── ADR-001-local-first-cloud-backed-data.md
│   ├── ADR-002-idempotent-writes.md
│   └── ADR-003-cache-and-queue.md
│
└── planning/
    ├── capacity-estimation.md
    ├── failure-mode-analysis.md
    └── implementation-roadmap.md
```

## Documentation Guide

| Document | Description |
|---|---|
| [Current State Review](docs/current-state-review.md) | Analysis of the existing application |
| [HLD and System Flows](docs/hld-and-flows.md) | High-Level Design and architecture flows |
| [LLD and API Contracts](docs/lld-and-api-contracts.md) | Low-Level Design and REST API specifications |
| [Security and Reliability](docs/security-and-reliability.md) | Proposed security and reliability strategies |
| [Interview Walkthrough](docs/interview-walkthrough.md) | Explaining the project in interviews |

## Architecture Diagrams

- [Current Architecture](diagrams/current-architecture.mmd)
- [Proposed Scalable Architecture](diagrams/proposed-architecture.mmd)

## Database Design

[View Proposed PostgreSQL Schema](schemas/proposed-postgresql-schema.sql)

The proposed schema includes users, categories, transactions, budgets, savings goals, notifications, and idempotency keys.

## Architecture Decision Records

1. [ADR-001: Local-First and Cloud-Backed Data Architecture](decisions/ADR-001-local-first-cloud-backed-data.md)
2. [ADR-002: Idempotent API Writes](decisions/ADR-002-idempotent-writes.md)
3. [ADR-003: Caching and Asynchronous Processing](decisions/ADR-003-cache-and-queue.md)

## Capacity and Reliability Planning

- [Capacity Estimation](planning/capacity-estimation.md)
- [Failure Mode Analysis](planning/failure-mode-analysis.md)
- [Implementation Roadmap](planning/implementation-roadmap.md)

## Key System Design Concepts Covered

- High-Level Design (HLD).
- Low-Level Design (LLD).
- REST API Design.
- Relational Database Design.
- PostgreSQL Schema and Indexing.
- Authentication and Authorization.
- Horizontal and Vertical Scaling.
- Redis Caching.
- Message Queues.
- Idempotency.
- Offline Synchronization.
- Failure Handling.
- Capacity Estimation.
- Reliability and Recovery.
- Architecture Decision Records (ADR).

## Learning Outcomes

Through this case study, I explored:

- How to evaluate an existing application's architecture.
- How to identify architectural limitations.
- How to design scalable backend components.
- How to model relational data using PostgreSQL.
- How to design reliable APIs.
- How to estimate application capacity.
- How to evaluate architectural trade-offs.
- How to plan incremental system evolution.

## Project Scope and Accuracy

This repository contains architecture analysis and proposed design documentation.

It does not claim that the proposed backend, Redis, load balancer, message queue, or horizontal scaling infrastructure is already implemented.

Capacity estimates are illustrative assumptions and not measured production metrics.

## Author

Harshwardhan Misal

**Project:** NexSpend AI – System Design Case Study

**GitHub:** [NexSpendAI-System-Design](https://github.com/harshmisal07/NexSpendAI-System-Design)



---


## current-state-review.md

# Current State Architecture Review – NexSpend AI

## 1. Introduction

This document analyzes the existing architecture of NexSpend AI, an expense-tracking mobile application built using React Native and Expo.

The purpose of this review is to understand how the current application manages user authentication, financial data, local storage, cloud backup, and analytics.

This analysis represents the existing implementation, not the proposed future architecture.

## 2. Existing Technology Stack

| Layer | Technology |
|---|---|
| Mobile Application | React Native |
| Development Framework | Expo |
| Programming Language | JavaScript |
| Local Data Storage | AsyncStorage |
| Database Technology | PostgreSQL |
| Authentication | Existing authentication service |
| Cloud Backup | Cloud backup service |
| Analytics | Client-side processing |

## 3. Existing Architecture Overview

The current application follows a client-centric architecture.

The mobile application handles most of the financial data operations locally. Authentication and cloud backup are handled through separate cloud services.

### Main Components

**1. Mobile Application**
- Provides the user interface.
- Handles expense and income operations.
- Manages budgets and savings goals.
- Displays financial analytics.
- Manages application navigation.

**2. Local Storage**
- Stores transaction information.
- Stores category and budget information.
- Stores savings goals.
- Maintains gamification-related information.
- Uses AsyncStorage for local persistence.

**3. Authentication Service**
- Handles user authentication.
- Provides the authentication functionality used by the application.

**4. Cloud Backup**
- Supports backup and restoration of application data.
- Stores serialized application data in a PostgreSQL-backed cloud database.
- Associates backup records with individual user identifiers.
- Uses an upsert operation to update existing backup records.

**5. Analytics Engine**
- Processes financial information locally.
- Calculates spending summaries.
- Generates insights based on available transaction data.

## 4. Current Data Flow

### User Authentication Flow

1. User opens the application.
2. User enters authentication credentials.
3. The authentication service processes the request.
4. Authentication status is returned to the application.
5. The application provides access according to the authentication state.

### Transaction Management Flow

1. User enters an expense or income.
2. The application validates the input.
3. Transaction information is stored locally.
4. The application updates relevant financial summaries.
5. Analytics are calculated using locally available data.

### Cloud Backup Flow

1. User initiates a cloud backup.
2. The application collects the relevant application data.
3. Data is serialized into a JSON snapshot.
4. The backup is sent to the cloud backup service.
5. The backup record is inserted or updated in PostgreSQL.

### Restore Flow

1. User requests data restoration.
2. The application retrieves the available backup.
3. The stored JSON snapshot is processed.
4. Application data is restored to local storage.

## 5. Current Database and Storage Strategy

The existing implementation uses a combination of local storage and cloud persistence.

| Data Category | Current Storage |
|---|---|
| Transactions | AsyncStorage |
| Budgets | AsyncStorage |
| Savings Goals | AsyncStorage |
| Gamification Data | AsyncStorage |
| Cloud Backup Snapshot | PostgreSQL |
| Analytics Results | Calculated locally |

The current design is primarily local-first.

PostgreSQL is used for cloud backup persistence in the reviewed implementation. It is not yet the centralized database for every transaction operation.

## 6. Architectural Characteristics

### Advantages

- Local data access is fast.
- Basic financial operations can be performed without waiting for a remote database request.
- Reduces continuous network dependency for local operations.
- Cloud backup provides an additional data recovery mechanism.
- Client-side analytics reduce server-side computation requirements.

### Limitations

- Transaction data is primarily managed locally.
- Real-time synchronization across multiple devices is limited.
- Centralized transaction querying is not available in the reviewed implementation.
- Cloud backup depends on network availability.
- Large backup snapshots may become expensive to transfer and process.
- Client-side data management becomes more difficult as application complexity increases.

## 7. Scalability Challenges

The current architecture is suitable for a client-centric application, but future growth introduces several challenges.

| Challenge | Potential Impact |
|---|---|
| Local-first data management | Difficult multi-device synchronization |
| Large JSON backups | Increased transfer time |
| Limited centralized querying | Difficult cross-device reporting |
| Client-side analytics | Increased workload on mobile devices |
| Backup dependency on network | Delayed backup operations |

These are architectural observations, not measured production performance problems.

## 8. Security Considerations

Important security areas for the existing implementation include:

- Secure authentication handling.
- User-specific backup access.
- Protection of sensitive financial information.
- Secure communication over HTTPS.
- Validation of backup ownership.
- Proper access restrictions at the database level.

The reviewed source snapshot does not contain all database security policies and migrations. Therefore, the exact production security configuration cannot be fully verified here.

## 9. Current Architecture Summary

NexSpend AI currently uses a client-centric, local-first architecture with cloud authentication and PostgreSQL-backed cloud backup.

The mobile application manages most financial operations locally, while cloud persistence is primarily used for backup and restoration.

This architecture provides a useful foundation for a personal finance application.

However, a future version designed for larger-scale usage would benefit from centralized transaction management, structured database operations, dedicated API services, and improved synchronization.

## 10. Transition to Proposed Architecture

The next stage of this case study will design a future architecture that addresses the limitations identified above.

The proposed architecture will explore:

- Centralized PostgreSQL database.
- Backend API services.
- Multi-device synchronization.
- Database indexing and optimization.
- Caching.
- Load balancing.
- Background processing.
- Reliability and fault tolerance.

**Important:** These are proposed architectural improvements and are not claims about the currently deployed application.



---


## hld-and-flows.md

# High-Level Design (HLD) – NexSpend AI

## 1. Introduction

This document describes the proposed High-Level Design (HLD) of NexSpend AI.

The objective is to evolve the existing client-centric expense-tracking application into a scalable, secure, and maintainable system.

The proposed architecture introduces centralized backend services, structured PostgreSQL persistence, caching, and asynchronous processing.

**Architecture Status:** Proposed Future Architecture (TO-BE).

The components described here are design recommendations and are not claims about the currently deployed application.

---

## 2. System Requirements

### Functional Requirements

The system should support:

1. User registration and authentication.
2. User profile management.
3. Adding, updating, and deleting transactions.
4. Expense and income categorization.
5. Monthly budget management.
6. Savings goal management.
7. Financial reports and analytics.
8. Cloud data synchronization.
9. Backup and recovery.
10. Financial insights.

### Non-Functional Requirements

| Requirement | Description |
|---|---|
| Scalability | Support increasing users and transaction volumes |
| Availability | Keep essential application functionality accessible |
| Security | Protect authentication and financial data |
| Performance | Provide responsive API operations |
| Reliability | Handle service and database failures |
| Maintainability | Keep services modular and manageable |
| Consistency | Maintain accurate financial records |

---

## 3. Proposed System Architecture

The proposed architecture follows a layered design.

### Layer 1: Client Layer

**React Native Mobile Application**

Responsibilities:

- Display the user interface.
- Collect transaction information.
- Validate basic input.
- Communicate with backend APIs.
- Display financial reports.
- Maintain appropriate local application state.

### Layer 2: Traffic Management Layer

**Load Balancer**

Responsibilities:

- Distribute incoming requests across backend instances.
- Perform health checks.
- Avoid routing traffic to unhealthy instances.

**API Gateway**

Responsibilities:

- Provide a single entry point for client requests.
- Route requests to appropriate services.
- Apply request validation.
- Enforce rate limits.
- Handle authentication token verification or delegate verification.

### Layer 3: Application Layer

The proposed backend contains logical service modules.

**Authentication Module**
- Handles user identity verification.
- Manages authorization checks.

**Transaction Service**
- Creates transactions.
- Updates transaction records.
- Deletes transactions.
- Retrieves transaction history.

**Budget Service**
- Manages monthly budgets.
- Tracks budget utilization.

**Savings Goal Service**
- Creates and updates savings goals.
- Tracks progress.

**Analytics Service**
- Generates financial summaries.
- Calculates spending trends.
- Produces monthly reports.

**Notification and Background Processing Module**
- Processes asynchronous tasks.
- Handles scheduled notifications and report generation.

These are logical service boundaries. They do not require deploying every module as a separate microservice.

### Layer 4: Data Layer

**PostgreSQL Database**

PostgreSQL is the primary proposed database.

It stores:

- User profiles.
- Transactions.
- Categories.
- Budgets.
- Savings goals.
- Financial summaries.
- Notification records.

**Redis Cache – Proposed**

Potential use cases:

- Frequently requested dashboard summaries.
- Cached category information.
- Temporary session-related data where appropriate.
- Rate-limiting counters.

**Message Queue – Proposed**

Potential use cases:

- Background report generation.
- Notifications.
- Data synchronization tasks.
- Other asynchronous operations.

---

## 4. High-Level Architecture Flow

The following diagram represents the proposed future architecture.

```mermaid
flowchart TD
    A[User] --> B[React Native Mobile App]
    B --> C[Load Balancer]
    C --> D[API Gateway]

    D --> E[Authentication Module]
    D --> F[Transaction Service]
    D --> G[Budget Service]
    D --> H[Savings Goal Service]
    D --> I[Analytics Service]

    F --> J[(PostgreSQL)]
    G --> J
    H --> J
    E --> J
    I --> J

    F --> K[(Redis Cache)]
    I --> K

    F --> L[Message Queue]
    G --> L
    L --> M[Background Workers]
    M --> J
```

**Note:** This is a conceptual target architecture. It does not represent the current deployed infrastructure.

---

## 5. Transaction Creation Flow

Consider a user adding an expense of ₹500.

1. User opens the NexSpend AI application.
2. User enters transaction details.
3. Mobile application sends a POST request.
4. Load balancer routes the request to a healthy backend instance.
5. API Gateway validates the incoming request.
6. Authentication and authorization are checked.
7. Transaction Service validates the transaction data.
8. The service stores the transaction in PostgreSQL.
9. The database confirms the successful operation.
10. The backend returns a success response.
11. The mobile application updates the displayed transaction list.

### Transaction Flow Diagram

```mermaid
sequenceDiagram
    actor User
    participant App as Mobile App
    participant API as API Gateway
    participant TS as Transaction Service
    participant DB as PostgreSQL

    User->>App: Enter expense details
    App->>API: POST /api/v1/transactions
    API->>TS: Forward authenticated request
    TS->>TS: Validate transaction
    TS->>DB: INSERT transaction
    DB-->>TS: Commit successful
    TS-->>API: Transaction created
    API-->>App: HTTP 201 Created
    App-->>User: Display updated transaction
```

---

## 6. Dashboard Analytics Flow

When a user opens the dashboard:

1. Mobile application requests dashboard information.
2. API Gateway routes the request to Analytics Service.
3. Analytics Service checks Redis for a cached summary.
4. If cached data exists and is valid, it is returned.
5. Otherwise, the service retrieves the required data from PostgreSQL.
6. Financial summaries are calculated.
7. The result may be cached in Redis.
8. The response is returned to the mobile application.

### Analytics Flow Diagram

```mermaid
flowchart TD
    A[User Opens Dashboard] --> B[Analytics API]
    B --> C{Data Available in Redis?}
    C -->|Yes| D[Return Cached Summary]
    C -->|No| E[Query PostgreSQL]
    E --> F[Calculate Financial Summary]
    F --> G[Update Redis Cache]
    G --> H[Return Analytics]
    D --> H
    H --> I[Display Dashboard]
```

---

## 7. Database Architecture

The proposed database uses PostgreSQL as the primary relational database.

### Main Entities

| Entity | Purpose |
|---|---|
| users | Stores user profile information |
| transactions | Stores income and expense records |
| categories | Stores transaction categories |
| budgets | Stores budget limits |
| savings_goals | Stores savings targets |
| notifications | Stores notification information |

### Database Relationships

- One user can have multiple transactions.
- One category can be associated with multiple transactions.
- One user can create multiple budgets.
- One user can create multiple savings goals.
- One user can have multiple notifications.

Detailed tables, constraints, relationships, and indexes will be covered in the PostgreSQL database design document.

---

## 8. Scalability Strategy

The proposed system can evolve gradually as usage increases.

### Horizontal Scaling

Multiple backend instances can run behind a load balancer.

### Database Optimization

PostgreSQL indexing, query optimization, connection pooling, and transaction management can improve database performance.

### Caching

Redis can reduce repeated database queries for frequently accessed data.

### Asynchronous Processing

A message queue can move non-critical background tasks outside the main request-response cycle.

### Database Read Scaling

Read replicas may be introduced when read traffic becomes sufficiently high and the application can tolerate replication lag for selected queries.

These strategies should be introduced based on measured bottlenecks rather than added unnecessarily.

---

## 9. Reliability and Fault Tolerance

The proposed architecture should consider:

- Backend health checks.
- Request timeouts.
- Controlled retry mechanisms.
- Database connection management.
- Database backups.
- Error logging and monitoring.
- Queue retry and dead-letter handling.
- Graceful handling of unavailable services.

Financial transaction writes should use appropriate database transactions and idempotency controls to prevent duplicate operations.

---

## 10. HLD Summary

The proposed NexSpend AI architecture separates client responsibilities, traffic management, application logic, and data persistence.

PostgreSQL acts as the primary database, while Redis and message queues are optional supporting components for future performance and scalability requirements.

This design provides a foundation for evolving NexSpend AI from a primarily local-first application into a centralized, API-driven financial management platform.

**Architecture Classification: Proposed Scalable Architecture (TO-BE).**



---


## lld-and-api-contracts.md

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



---


## security-and-reliability.md

# Security and Reliability Architecture – NexSpend AI

## 1. Introduction

Security and reliability are critical requirements for a financial management application like NexSpend AI.

This document describes the proposed security architecture, data protection mechanisms, failure handling strategies, backup policies, and reliability practices.

The objective is to protect sensitive financial information while ensuring that the system remains reliable and recoverable during unexpected failures.

**Architecture Status:** Proposed Future Design (TO-BE).

The recommendations in this document are design proposals, not claims that all these mechanisms are currently deployed.

---

## 2. Security Objectives

The proposed architecture follows these security objectives:

| Objective | Description |
|---|---|
| Confidentiality | Prevent unauthorized access to financial information |
| Integrity | Prevent unauthorized modification of records |
| Availability | Keep essential services accessible |
| Authentication | Verify the identity of users |
| Authorization | Control access to user-owned resources |
| Accountability | Maintain logs of important system activities |

---

## 3. Authentication Architecture

Authentication verifies the identity of a user before allowing access to protected resources.

### Proposed Authentication Flow

1. User opens the mobile application.
2. User submits login credentials.
3. Authentication service verifies the credentials.
4. An access token is issued after successful authentication.
5. The mobile application securely stores the token.
6. The application sends the token with protected API requests.
7. Backend middleware verifies the token.
8. The request proceeds only if authentication succeeds.

### Authentication Flow Diagram

```mermaid
sequenceDiagram
    actor User
    participant App as Mobile App
    participant Auth as Authentication Service
    participant API as Backend API

    User->>App: Enter credentials
    App->>Auth: Submit login request
    Auth-->>App: Return access token
    App->>API: Request with access token
    API->>API: Verify token
    API-->>App: Return authorized response
```

### Security Recommendations

- Use short-lived access tokens.
- Implement secure token refresh.
- Never store passwords in plain text.
- Use established authentication standards.
- Protect sensitive tokens using platform-secure storage.
- Support account sign-out and token revocation.

---

## 4. Authorization and Access Control

Authentication alone is not sufficient.

The system must also verify whether a user is authorized to access a particular resource.

### User-Level Data Isolation

Every financial record must belong to an authenticated user.

For example:

User A must not be able to retrieve or modify User B's transactions.

### Authorization Rules

1. Derive the user identity from verified authentication credentials.
2. Never trust a user ID supplied only through request parameters.
3. Include ownership conditions in database queries.
4. Validate resource ownership before updates and deletions.
5. Apply appropriate database-level access restrictions.
6. Prevent insecure direct object reference vulnerabilities.

### Example SQL Query

```sql
SELECT *
FROM transactions
WHERE id = $1
AND user_id = $2;
```

Here:

- `$1` represents the requested transaction ID.
- `$2` represents the authenticated user's ID.

The backend must derive the second value from the verified authentication context.

---

## 5. Data Protection

Financial information must be protected throughout its lifecycle.

### Data in Transit

- Use HTTPS for all external API communication.
- Enforce TLS.
- Reject insecure HTTP requests.
- Avoid transmitting sensitive information through URL parameters.

### Data at Rest

- Use database storage encryption where supported.
- Restrict database access through dedicated credentials.
- Protect database backups.
- Avoid storing unnecessary personal information.

### Sensitive Information

The following information requires appropriate protection:

- Email addresses.
- Authentication credentials and tokens.
- Transaction descriptions.
- Financial amounts.
- Account-related information.

Passwords must be handled by a secure authentication system rather than stored directly in application tables.

---

## 6. API Security

The proposed API layer should implement multiple security controls.

| Security Control | Purpose |
|---|---|
| Input Validation | Reject invalid request data |
| Rate Limiting | Restrict excessive requests |
| HTTPS | Protect communication |
| Authentication | Verify user identity |
| Authorization | Enforce resource ownership |
| SQL Parameterization | Prevent SQL injection |
| Request Size Limits | Prevent oversized requests |
| Secure Error Handling | Avoid exposing internal details |
| Audit Logging | Track important operations |

### Rate Limiting Example

A proposed rate-limiting policy might allow a configurable number of requests per user within a time window.

For example:

- 100 requests per minute for standard API operations.
- Lower limits for expensive analytics operations.
- Stricter limits for authentication endpoints.

These values are illustrative starting points, not measured production requirements.

---

## 7. Database Reliability

PostgreSQL is the proposed primary database.

The following mechanisms can improve database reliability:

### Database Transactions

Related database operations should execute within an appropriate transaction.

Example:

```sql
BEGIN;

INSERT INTO transactions (
    user_id,
    category_id,
    type,
    amount,
    transaction_date
)
VALUES (
    $1,
    $2,
    'EXPENSE',
    500.00,
    CURRENT_DATE
);

COMMIT;
```

If an operation fails before commit, the transaction should be rolled back.

### Constraints

Use:

- Primary keys.
- Foreign keys.
- Unique constraints.
- Check constraints.
- Not-null constraints.

These constraints help maintain data integrity.

### Connection Pooling

Connection pooling reduces the overhead of repeatedly creating database connections.

A bounded connection pool should be configured according to database capacity and application traffic.

---

## 8. Failure Handling Strategy

A reliable system must anticipate failures.

| Failure Scenario | Potential Impact | Proposed Handling |
|---|---|---|
| Backend instance failure | Requests may fail | Health checks and traffic rerouting |
| Database unavailable | Financial operations stop | Controlled retries and recovery |
| Network interruption | Request timeout | Safe retry with idempotency |
| Redis unavailable | Cache misses | Fall back to PostgreSQL |
| Message queue unavailable | Background tasks delayed | Retry and durable message handling |
| Invalid API request | Operation rejected | Validation and structured errors |
| Backup failure | Recovery point may be lost | Alerting and backup retry |

---

## 9. Retry and Idempotency

Retries are useful when temporary network or service failures occur.

However, financial operations must not be duplicated.

The proposed architecture uses idempotency keys for important write operations.

### Example

1. Client sends a transaction creation request.
2. Backend creates the transaction.
3. Network connection fails before the response reaches the client.
4. Client retries with the same idempotency key.
5. Backend recognizes the previous request.
6. Backend returns the previously recorded result.

The same key must not be reused for a different request payload.

---

## 10. Backup and Disaster Recovery

Database backups are essential for financial data protection.

### Proposed Backup Strategy

- Schedule regular PostgreSQL backups.
- Store backups separately from the primary database.
- Encrypt backup files.
- Restrict backup access.
- Test restoration periodically.
- Monitor backup completion.
- Consider point-in-time recovery where supported.

### Illustrative Recovery Targets

| Metric | Proposed Target |
|---|---|
| Recovery Point Objective (RPO) | 15 minutes |
| Recovery Time Objective (RTO) | 1 hour |

These are planning targets only. Achieving them requires appropriate backup frequency, infrastructure, monitoring, and tested recovery procedures.

### Disaster Recovery Process

1. Detect the database failure.
2. Assess the extent of data loss or corruption.
3. Restore the latest valid backup or recover to a selected point in time.
4. Validate database integrity.
5. Reconnect backend services.
6. Verify critical application operations.
7. Monitor the restored system.

---

## 11. Monitoring and Logging

The proposed system should monitor:

### Application Metrics

- API response time.
- Request count.
- Error rate.
- Backend instance health.
- Authentication failures.

### Database Metrics

- Active connections.
- Query execution time.
- Slow queries.
- Database CPU and memory usage.
- Storage utilization.

### Infrastructure Metrics

- Server availability.
- CPU utilization.
- Memory utilization.
- Network traffic.
- Queue processing delays.

### Logging Recommendations

- Use structured application logs.
- Include request correlation IDs.
- Avoid logging passwords and access tokens.
- Avoid unnecessary sensitive financial information.
- Restrict access to production logs.

---

## 12. Reliability Design Principles

The proposed architecture follows these principles:

1. Fail safely when dependencies become unavailable.
2. Avoid unlimited automatic retries.
3. Use timeouts for external service calls.
4. Make important write operations idempotent.
5. Maintain regular database backups.
6. Monitor critical system metrics.
7. Test disaster recovery procedures.
8. Keep financial database operations consistent.
9. Avoid making cache availability mandatory for core transactions.

---

## 13. Security and Reliability Summary

The proposed NexSpend AI architecture combines authentication, authorization, encryption, database constraints, rate limiting, monitoring, backup, and recovery mechanisms.

These practices are intended to protect financial information and improve the reliability of the application as it evolves.

**Design Status: Proposed Security and Reliability Architecture (TO-BE).**



---


## interview-walkthrough.md

# NexSpend AI – System Design Interview Walkthrough

## 1. Project Introduction

NexSpend AI is a mobile expense-tracking application designed to help users manage their personal finances.

The application supports financial features such as:

- Expense and income tracking.
- Budget management.
- Savings goals.
- Financial analytics.
- User authentication.

I created a separate System Design case study based on this application to understand its existing architecture and explore how it could evolve into a scalable system.

## 2. Existing Architecture (AS-IS)

The current application follows a client-centric, local-first architecture.

Its major components are:

- React Native and Expo for the mobile application.
- AsyncStorage for local application data.
- An existing authentication service.
- PostgreSQL for storing cloud backup snapshots.
- Local processing for analytics.

The current architecture prioritizes a responsive mobile experience and local data access.

## 3. Architecture Challenges

As the application grows, some architectural challenges may arise:

1. Local data synchronization across multiple devices.
2. Reliable cloud persistence of financial records.
3. Database scalability.
4. Handling duplicate API requests.
5. Efficient dashboard analytics.
6. Background task processing.
7. Failure recovery and monitoring.

These challenges motivated the proposed architecture.

## 4. Proposed Architecture (TO-BE)

The proposed architecture introduces a centralized backend with clearly separated responsibilities.

Major components include:

- React Native mobile client.
- Load balancer.
- API gateway.
- Logical application service modules.
- PostgreSQL database.
- Redis cache.
- Message Queue.
- Background workers.

The architecture separates client responsibilities, business logic, persistent storage, caching, and asynchronous processing.

These components are proposed improvements, not claims about the current deployment.

## 5. Database Design

PostgreSQL is proposed as the primary database.

The proposed schema includes:

- Users.
- Categories.
- Transactions.
- Budgets.
- Savings Goals.
- Notifications.
- Idempotency Keys.

Relationships and constraints help maintain data consistency.

Indexes are proposed for frequently queried fields to improve database performance.

## 6. API Design

The proposed backend exposes REST APIs for:

- Transaction management.
- Budget management.
- Savings goals.
- Financial analytics.

The API design includes:

- Request validation.
- Authentication and authorization.
- Pagination.
- Standard HTTP status codes.
- Consistent error responses.
- Idempotency for important write operations.

## 7. Scalability Strategy

For increasing traffic, the proposed architecture uses several scaling strategies.

### Horizontal Scaling

Multiple backend instances can handle incoming requests behind a load balancer.

### Database Optimization

PostgreSQL indexes, query optimization, and connection pooling can improve database efficiency.

### Caching

Redis can reduce repeated database reads for frequently accessed information.

### Asynchronous Processing

A Message Queue can move notifications and other non-critical operations into background workers.

## 8. Reliability and Failure Handling

The proposed design considers:

- Database failures.
- API server crashes.
- Internet connectivity issues.
- Redis failures.
- Queue processing failures.
- Duplicate transaction requests.

Mitigation strategies include retries, idempotency, monitoring, backups, health checks, and recovery procedures.

## 9. Capacity Estimation

For an illustrative scenario of 100,000 registered users:

- Daily Active Users: 20,000.
- Transactions per active user per day: 3.
- Daily transactions: 60,000.
- Estimated API requests: 400,000 per day.
- Average API traffic: approximately 4.63 RPS.
- Estimated peak traffic: approximately 23.15 RPS.

These are planning assumptions, not measured production metrics.

## 10. Key Design Decisions

The case study documents three major Architecture Decision Records:

1. Local-first and cloud-backed data architecture.
2. Idempotent API writes.
3. Caching and asynchronous processing.

Each decision includes its context, alternatives, trade-offs, and consequences.

## 11. Future Improvements

Potential future improvements include:

- More advanced offline synchronization.
- Conflict resolution.
- Database read replicas when justified.
- Improved observability.
- Automated load testing.
- Disaster recovery validation.
- Further analytics optimization.

## 12. Interview Conclusion

This case study helped me understand how to evaluate an existing mobile application's architecture and design a path toward scalability.

Rather than assuming that every application needs microservices or complex infrastructure, I focused on identifying actual architectural limitations and proposing components based on specific requirements.

The key learning was understanding the trade-offs between simplicity, performance, consistency, reliability, and scalability.



---


## proposed-postgresql-schema.sql

```sql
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

```


---


## current-architecture.mmd

```mermaid
flowchart TD
    U[User]

    subgraph CLIENT["Mobile Application - React Native + Expo"]
        UI[User Interface]
        LOGIC[Application Logic]
        STORAGE[(AsyncStorage)]
        ANALYTICS[Local Analytics]
    end

    subgraph CLOUD["Cloud Services"]
        AUTH[Authentication Service]
        BACKUP[Cloud Backup Service]
        DB[(PostgreSQL)]
    end

    U --> UI
    UI --> LOGIC

    LOGIC <--> STORAGE
    LOGIC --> ANALYTICS
    ANALYTICS --> UI

    LOGIC <--> AUTH
    LOGIC --> BACKUP
    BACKUP <--> DB

```


---


## proposed-architecture.mmd

```mermaid
flowchart TD
    USER[User]

    subgraph CLIENT["Client Layer"]
        APP[React Native Mobile App]
    end

    subgraph TRAFFIC["Traffic Management Layer"]
        LB[Load Balancer]
        GW[API Gateway]
    end

    subgraph SERVICES["Application Layer"]
        AUTH[Authentication Module]
        TS[Transaction Service]
        BS[Budget Service]
        SS[Savings Goal Service]
        AS[Analytics Service]
    end

    subgraph DATA["Data Layer"]
        DB[(PostgreSQL)]
        REDIS[(Redis Cache)]
    end

    subgraph ASYNC["Background Processing"]
        MQ[Message Queue]
        WORKER[Background Workers]
    end

    USER --> APP
    APP --> LB
    LB --> GW

    GW --> AUTH
    GW --> TS
    GW --> BS
    GW --> SS
    GW --> AS

    AUTH --> DB
    TS --> DB
    BS --> DB
    SS --> DB
    AS --> DB

    TS <--> REDIS
    AS <--> REDIS

    TS --> MQ
    BS --> MQ
    MQ --> WORKER
    WORKER --> DB

```


---


## ADR-001-local-first-cloud-backed-data.md

# ADR-001: Local-First and Cloud-Backed Data Architecture

## Status
Accepted for the current implementation review and proposed future architecture.

## Context

NexSpend AI is a mobile expense-tracking application where users manage transactions, budgets, categories, savings goals, and financial insights.

The existing application follows a client-centric, local-first approach.

The reviewed implementation stores core application data locally using AsyncStorage. Authentication is handled through an existing authentication service, while cloud backup data is stored in PostgreSQL as a serialized JSON snapshot.

As the application grows, relying entirely on local storage can introduce challenges involving data synchronization, device migration, recovery, and multi-device access.

## Decision

We distinguish between two architectural approaches:

### Current Architecture (AS-IS)

- Store transactions, budgets, categories, and savings goals locally.
- Perform analytics on the mobile device.
- Use the existing authentication service for user authentication.
- Store cloud backup snapshots in PostgreSQL.
- Restore application data from available cloud backups.

### Proposed Architecture (TO-BE)

- Use PostgreSQL as the primary persistent database.
- Introduce backend APIs for transaction, budget, and savings operations.
- Keep local storage for temporary data and offline access.
- Synchronize local changes with the backend when connectivity is available.
- Implement conflict resolution for concurrent updates.

## Alternatives Considered

### Option 1: Fully Local Storage

Advantages:
- Simple implementation.
- Fast local operations.
- Works without internet connectivity.

Disadvantages:
- Limited multi-device synchronization.
- Device loss can cause data loss without backups.
- Difficult to support centralized analytics.

### Option 2: Fully Cloud-Based Storage

Advantages:
- Centralized data management.
- Easier multi-device access.
- Centralized backup and recovery.

Disadvantages:
- Requires internet connectivity for normal operations.
- Network latency affects user experience.
- Backend infrastructure and operating costs increase.

### Option 3: Hybrid Local-First Architecture

Advantages:
- Supports offline usage.
- Provides centralized cloud persistence.
- Enables synchronization across devices.
- Balances responsiveness and data availability.

Disadvantages:
- Requires synchronization logic.
- Conflict resolution adds complexity.
- Requires reliable retry and error-handling mechanisms.

## Consequences

The current implementation retains its local-first behavior with cloud backup.

The proposed hybrid architecture will provide a migration path toward centralized PostgreSQL persistence while maintaining a responsive mobile experience.

This decision does not mean that the proposed synchronization system or centralized backend is already implemented.

## Future Considerations

- Offline transaction creation.
- Background synchronization.
- Conflict resolution strategies.
- Retry mechanisms for failed synchronization.
- Multi-device consistency.
- Data backup and recovery policies.



---


## ADR-002-idempotent-writes.md

# ADR-002: Idempotent API Writes

## Status
Proposed

## Context

NexSpend AI allows users to create and manage financial transactions.

Mobile applications operate over networks that can be slow or unreliable. A client may retry an API request when it does not receive a response, even if the server has already processed the original request.

Without protection, repeated requests can create duplicate financial transactions.

For an expense-tracking application, duplicate transactions can produce incorrect balances, budgets, and financial reports.

## Decision

The proposed backend will support idempotency for important write operations.

The mobile client will generate a unique idempotency key for each logical write request.

Example:

`Idempotency-Key: 7f8a9b2c-1234-4567-8901-abcdef123456`

The backend will:

1. Receive the request and idempotency key.
2. Check whether the key has already been processed.
3. If it is new, process the transaction.
4. Store the result associated with the key.
5. If the same key is received again, return the previously stored result instead of creating another transaction.

## Proposed Database Design

The proposed `idempotency_keys` table will contain:

- id
- user_id
- idempotency_key
- request_hash
- response_status
- response_body
- created_at

A unique constraint on `(user_id, idempotency_key)` will prevent duplicate key records for the same user.

## Example Scenario

### First Request

- User creates a ₹500 expense.
- Client sends an API request with key `abc-123`.
- Backend processes the request.
- One transaction is created.
- The response is stored.

### Retry Request

- Client does not receive the original response.
- Client retries using the same key `abc-123`.
- Backend identifies the previously processed request.
- Backend returns the stored response.
- No duplicate transaction is created.

## Important Rules

- Generate a new key for every new logical operation.
- Reuse the same key when retrying that operation.
- Reject reuse of the same key with a different request payload.
- Scope keys to authenticated users.
- Define an appropriate key-retention period.
- Use database transactions to ensure atomic processing.

## Consequences

Advantages:
- Prevents duplicate financial transactions.
- Makes network retries safer.
- Improves reliability of mobile API operations.
- Protects financial reports from duplicate writes.

Trade-offs:
- Requires additional database storage.
- Adds backend processing logic.
- Requires key expiration and cleanup policies.

## Scope

This is a proposed backend reliability mechanism.

It is not claimed to be implemented in the currently published NexSpend AI application.



---


## ADR-003-cache-and-queue.md

# ADR-003: Caching and Asynchronous Processing

## Status
Proposed

## Context

NexSpend AI provides dashboards, transaction summaries, budget information, and financial insights.

As the number of users and transactions increases, repeatedly calculating the same analytics and processing every operation synchronously can increase database load and API response times.

The proposed architecture needs mechanisms to improve read performance and handle background tasks efficiently.

## Decision

The proposed architecture will introduce:

1. Redis for caching frequently accessed data.
2. A Message Queue for asynchronous background processing.

These components are proposed improvements and are not part of the verified current implementation.

## 1. Redis Cache

Redis will temporarily store frequently accessed information.

### Proposed Use Cases

- Dashboard summaries.
- Monthly expense totals.
- Frequently accessed budget information.
- Reusable analytics results.

### Example Flow

1. User opens the dashboard.
2. Backend checks Redis for the requested analytics.
3. If cached data exists, it returns the result.
4. If data is unavailable in Redis, the backend queries PostgreSQL.
5. The result is stored in Redis with an expiration time.
6. The result is returned to the client.

### Cache Invalidation

When relevant financial data changes, affected cache entries must be invalidated or refreshed.

PostgreSQL remains the source of truth. Redis is not the permanent database.

## 2. Message Queue

A Message Queue will allow the backend to process non-critical tasks asynchronously.

### Proposed Use Cases

- Sending notifications.
- Generating scheduled reports.
- Processing background analytics.
- Handling recurring financial reminders.

### Example Flow

1. User creates a transaction.
2. Backend validates and saves it in PostgreSQL.
3. Backend publishes a background job to the Message Queue.
4. A background worker receives the job.
5. The worker processes the required task.
6. The task status is recorded or monitored.

### Reliability Considerations

- Implement retry mechanisms.
- Handle failed messages.
- Use dead-letter queues where supported.
- Make background jobs idempotent.
- Monitor queue depth and processing delays.

For reliable event publishing, a transactional outbox pattern can be considered to avoid losing events between database commits and message publishing.

## Alternatives Considered

### Without Redis

Advantages:
- Simpler infrastructure.
- Fewer components to maintain.

Disadvantages:
- Repeated database queries.
- Higher database load as traffic increases.

### Without Message Queue

Advantages:
- Simpler request processing.
- Fewer infrastructure dependencies.

Disadvantages:
- Background tasks may increase API response time.
- Difficult to scale independent background workloads.
- Temporary failures can affect synchronous operations.

## Consequences

### Benefits

- Faster responses for frequently requested data.
- Reduced repeated database reads.
- Better separation of user-facing operations and background tasks.
- Independent scaling of background workers.

### Trade-offs

- Additional infrastructure and operational complexity.
- Cache invalidation challenges.
- Queue monitoring and failure recovery requirements.
- Additional deployment and maintenance costs.

## Scope

Redis and Message Queue are proposed components for the future scalable architecture.

They are not claimed to be deployed or implemented in the current published NexSpend AI application.



---


## capacity-estimation.md

# NexSpend AI – Capacity Estimation

## 1. Objective

Capacity estimation helps determine the approximate infrastructure requirements for NexSpend AI as the number of users grows.

This document estimates application traffic, API requests, database storage, and processing requirements.

All values are illustrative planning assumptions, not measured production traffic.

## 2. User Growth Assumptions

We consider three hypothetical growth stages.

| Metric | Stage 1 | Stage 2 | Stage 3 |
|---|---:|---:|---:|
| Registered Users | 10,000 | 50,000 | 100,000 |
| Daily Active Users (DAU) | 2,000 | 10,000 | 20,000 |
| Monthly Active Users (MAU) | 5,000 | 25,000 | 50,000 |
| Transactions per DAU/day | 3 | 3 | 3 |

Assumption: 20% of registered users are active daily.

## 3. Daily Transaction Volume

Formula:

Daily Transactions = DAU × Average Transactions per User

For 100,000 registered users:

- DAU = 20,000
- Average transactions per DAU = 3

Daily Transactions:

20,000 × 3 = 60,000 transactions/day

Monthly Transactions:

60,000 × 30 = 1,800,000 transactions/month

## 4. API Request Estimation

Assume each daily active user generates approximately:

| Operation | Requests per User/Day |
|---|---:|
| Dashboard | 5 |
| Transaction Operations | 6 |
| Budget Operations | 2 |
| Savings Operations | 2 |
| Authentication and Other Operations | 5 |
| Total | 20 |

For 20,000 DAU:

Daily API Requests:

20,000 × 20 = 400,000 requests/day

Average Requests Per Second:

400,000 ÷ 86,400 = 4.63 RPS

Assuming peak traffic is 5 times the average:

Peak RPS:

4.63 × 5 = 23.15 RPS

Therefore, the proposed architecture should initially plan for approximately 25 peak requests per second under these assumptions.

Actual peak traffic must be measured and validated through load testing.

## 5. Database Storage Estimation

Assumptions:

- 60,000 new transactions per day.
- Average stored transaction size: 1 KB.
- 30 days per month.

Daily Transaction Storage:

60,000 × 1 KB = 60 MB/day

Monthly Transaction Storage:

60 MB × 30 = 1,800 MB

Approximately 1.8 GB/month.

Annual Transaction Storage:

1.8 GB × 12 = 21.6 GB/year

This estimate covers transaction records only.

Additional storage is required for:

- User records.
- Categories.
- Budgets.
- Savings goals.
- Indexes.
- Backups.
- Database overhead.

Actual storage depends on schema, indexes, PostgreSQL data types, and operational configuration.

## 6. Read and Write Workload

Assume the following workload distribution:

- 80% read operations.
- 20% write operations.

For 400,000 daily API requests:

Read Requests:

400,000 × 80% = 320,000/day

Write Requests:

400,000 × 20% = 80,000/day

Redis can be introduced to reduce repeated database reads for suitable frequently accessed data.

PostgreSQL remains the source of truth.

## 7. Proposed Infrastructure Considerations

| Component | Responsibility |
|---|---|
| Load Balancer | Distributes incoming traffic |
| API Gateway | Routes and controls API requests |
| Application Backend | Handles business logic |
| PostgreSQL | Persistent application data |
| Redis | Frequently accessed cached data |
| Message Queue | Asynchronous background jobs |
| Background Workers | Process queued tasks |

These are proposed infrastructure components, not verified components of the current application deployment.

## 8. Scaling Strategy

### Vertical Scaling

Increase CPU, RAM, and storage capacity of the application or database server.

Useful during early growth stages.

### Horizontal Scaling

Run multiple backend instances behind a load balancer.

Useful when application traffic increases.

### Database Optimization

- Add indexes for frequently queried columns.
- Optimize SQL queries.
- Use database connection pooling.
- Monitor slow queries.
- Consider read replicas when read traffic justifies them.

### Caching

Use Redis for frequently accessed dashboard summaries and other suitable read-heavy data.

### Background Processing

Move non-critical operations such as notifications and scheduled reports to background workers.

## 9. Important Metrics to Monitor

- API requests per second.
- API response time.
- Error rate.
- CPU and memory utilization.
- PostgreSQL connection count.
- Database query latency.
- Cache hit ratio.
- Message queue depth.
- Background job processing time.
- Storage growth.

## 10. Conclusion

Under the illustrative assumption of 100,000 registered users and 20,000 daily active users, NexSpend AI may generate approximately:

- 60,000 transactions per day.
- 400,000 API requests per day.
- 4.63 average requests per second.
- 23.15 peak requests per second.
- 21.6 GB of annual transaction data growth.

These estimates provide an initial infrastructure planning baseline.

Actual infrastructure sizing should be based on production telemetry, load testing, query performance, and observed user behavior.



---


## failure-mode-analysis.md

# NexSpend AI – Failure Mode Analysis

## 1. Objective

Failure Mode Analysis identifies potential system failures, their impact, and recovery strategies.

The objective is to improve the reliability, availability, and data consistency of NexSpend AI.

This document describes proposed failure-handling strategies for the future architecture.

## 2. Potential Failure Scenarios

| Failure Scenario | Impact | Proposed Mitigation |
|---|---|---|
| PostgreSQL Database Failure | Data operations become unavailable | Database backups, recovery procedures, monitoring |
| API Server Crash | Users cannot access backend services | Multiple backend instances and health checks |
| Internet Connectivity Loss | Cloud operations fail | Local-first access and retry synchronization |
| Redis Failure | Cached data becomes unavailable | Fallback to PostgreSQL |
| Message Queue Failure | Background jobs are delayed | Retry mechanisms and dead-letter queues |
| Duplicate API Requests | Duplicate transactions may occur | Idempotency keys |
| Authentication Service Failure | Users may be unable to authenticate | Graceful error handling and service monitoring |
| Database Connection Exhaustion | New database requests fail | Connection pooling and connection limits |

## 3. Failure Handling Strategies

### 3.1 Database Failure

Problem:

PostgreSQL becomes unavailable because of infrastructure failure or connectivity issues.

Impact:

- Transaction creation may fail.
- Budget updates may become unavailable.
- Analytics queries may fail.

Proposed Solution:

- Configure automated database backups.
- Monitor database health.
- Use appropriate recovery procedures.
- Consider high-availability replication when justified.
- Return controlled API errors when database operations cannot complete.

### 3.2 API Server Failure

Problem:

An application backend instance crashes.

Impact:

Users may experience failed API requests.

Proposed Solution:

- Deploy multiple backend instances.
- Use health checks.
- Distribute traffic through a load balancer.
- Restart unhealthy instances automatically.
- Monitor application logs and errors.

### 3.3 Internet Connectivity Failure

Problem:

The mobile device loses internet connectivity.

Impact:

Cloud-based operations cannot complete.

Proposed Solution:

- Retain local-first functionality where supported.
- Store pending operations locally.
- Retry synchronization when connectivity returns.
- Use unique operation identifiers.
- Resolve synchronization conflicts carefully.

### 3.4 Redis Failure

Problem:

Redis becomes unavailable.

Impact:

Cached responses cannot be retrieved.

Proposed Solution:

- Treat PostgreSQL as the source of truth.
- Fall back to database queries.
- Monitor cache availability.
- Rebuild cache entries when Redis becomes available.

### 3.5 Message Queue Failure

Problem:

The queue becomes unavailable or background jobs cannot be processed.

Impact:

Notifications and scheduled background operations may be delayed.

Proposed Solution:

- Retry failed publishing and processing operations.
- Use a transactional outbox pattern for reliable event publishing.
- Implement dead-letter queues.
- Monitor queue depth and processing delays.

### 3.6 Duplicate Transaction Requests

Problem:

A mobile client retries a request after a timeout.

Impact:

The same financial transaction could be created more than once.

Proposed Solution:

- Use idempotency keys.
- Enforce database uniqueness constraints where appropriate.
- Return the original result for duplicate requests using the same key.

## 4. Reliability Mechanisms

| Mechanism | Purpose |
|---|---|
| Health Checks | Detect unhealthy services |
| Retry with Backoff | Retry temporary failures safely |
| Idempotency | Prevent duplicate operations |
| Database Backups | Recover lost data |
| Monitoring | Identify failures early |
| Connection Pooling | Manage database connections |
| Dead-Letter Queue | Isolate repeatedly failed jobs |
| Graceful Degradation | Preserve essential functionality during partial failures |

## 5. Recovery Objectives

The following are illustrative proposed targets, not measured production guarantees.

| Metric | Proposed Target |
|---|---|
| Recovery Point Objective (RPO) | 15 minutes |
| Recovery Time Objective (RTO) | 1 hour |

RPO defines the maximum acceptable amount of data loss measured in time.

RTO defines the target time for restoring a service after a failure.

These targets require appropriate backup frequency, infrastructure, and recovery testing.

## 6. Monitoring and Alerting

The proposed system should monitor:

- API error rate.
- API response time.
- Database availability.
- Database connection usage.
- CPU and memory usage.
- Redis availability.
- Message queue depth.
- Background job failures.
- Backup completion status.

Alerts should be generated when critical thresholds are exceeded.

## 7. Conclusion

Failure Mode Analysis helps identify weaknesses before they affect users.

By combining monitoring, retries, idempotency, backups, health checks, and recovery procedures, the proposed NexSpend AI architecture can become more resilient as the application grows.

All infrastructure mechanisms described here are proposed design improvements and are not claimed to be implemented in the current published application.



---


## implementation-roadmap.md

# NexSpend AI – Implementation Roadmap

## 1. Objective

This roadmap describes a phased approach for evolving NexSpend AI from its existing client-centric, local-first architecture toward a scalable, cloud-backed architecture.

The objective is to improve data consistency, reliability, maintainability, security, and scalability without rebuilding the mobile application from scratch.

This is a proposed future implementation plan, not a record of completed deployment work.

## 2. Phase 1 – Backend Foundation

### Goals
Establish a centralized backend for application data operations.

### Activities
- Design backend application structure.
- Define REST API contracts.
- Configure PostgreSQL.
- Implement user and transaction data models.
- Implement authentication and authorization integration.
- Add request validation and centralized error handling.

### Expected Outcome
A functional backend foundation capable of handling authenticated application requests.

## 3. Phase 2 – Core Feature Migration

### Goals
Move important financial data operations from local-only storage to cloud persistence.

### Activities
- Implement transaction APIs.
- Implement budget APIs.
- Implement savings goal APIs.
- Add category management.
- Implement database transactions.
- Add pagination and filtering.
- Migrate existing user data safely.

### Expected Outcome
Core financial data can be managed through centralized backend services.

## 4. Phase 3 – Synchronization and Reliability

### Goals
Maintain data consistency between the mobile application and backend.

### Activities
- Implement offline operation support.
- Build background synchronization.
- Add retry mechanisms.
- Introduce idempotency keys.
- Implement conflict resolution.
- Configure backup and recovery procedures.

### Expected Outcome
Reliable synchronization and reduced risk of duplicate or inconsistent financial records.

## 5. Phase 4 – Performance Optimization

### Goals
Improve API response times and database efficiency.

### Activities
- Analyze slow database queries.
- Add appropriate PostgreSQL indexes.
- Configure connection pooling.
- Introduce Redis caching.
- Implement cache invalidation.
- Optimize dashboard analytics.

### Expected Outcome
Improved read performance and more efficient database utilization.

## 6. Phase 5 – Background Processing

### Goals
Separate non-critical operations from synchronous API requests.

### Activities
- Introduce a Message Queue.
- Implement background workers.
- Move notifications to asynchronous processing.
- Schedule recurring financial reminders.
- Implement retry and dead-letter handling.
- Monitor background job execution.

### Expected Outcome
Improved responsiveness and independent background task processing.

## 7. Phase 6 – Scalability and Production Readiness

### Goals
Prepare the architecture for increasing user traffic.

### Activities
- Deploy multiple backend instances when required.
- Introduce load balancing.
- Configure health checks.
- Implement centralized logging and monitoring.
- Perform load and stress testing.
- Review security controls.
- Test backup restoration and disaster recovery.

### Expected Outcome
A more resilient and scalable production architecture backed by measurable performance results.

## 8. Phase Summary

| Phase | Focus | Main Deliverable |
|---|---|---|
| Phase 1 | Backend Foundation | Backend and PostgreSQL |
| Phase 2 | Core Feature Migration | Financial REST APIs |
| Phase 3 | Synchronization | Reliable data consistency |
| Phase 4 | Performance | Redis and DB optimization |
| Phase 5 | Background Processing | Queue and workers |
| Phase 6 | Scalability | Production readiness |

## 9. Implementation Principles

- Migrate incrementally rather than rebuilding everything.
- Preserve existing user data.
- Maintain backward compatibility where practical.
- Prioritize financial data correctness.
- Measure performance before optimizing.
- Introduce infrastructure components only when justified.
- Validate every migration through automated tests.
- Keep security and observability as continuous requirements.

## 10. Conclusion

The proposed roadmap provides a structured path for evolving NexSpend AI into a more scalable architecture.

Each phase builds on the previous one, reducing migration risk and allowing the system to evolve gradually.

The roadmap represents future engineering work and does not imply that these phases have already been implemented.

