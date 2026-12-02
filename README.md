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
## 📄 Complete System Design Case Study

Download or view the complete NexSpend AI System Design documentation.

- [📥 Download System Design Case Study (PDF)](./NexSpendAI_System_Design_Case_Study.pdf)
- [📘 View Complete Markdown Documentation](./NexSpendAI-System-Design-Complete.md)
