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
