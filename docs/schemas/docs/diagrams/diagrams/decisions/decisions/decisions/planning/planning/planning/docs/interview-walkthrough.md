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
