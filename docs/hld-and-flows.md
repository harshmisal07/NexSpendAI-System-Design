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
