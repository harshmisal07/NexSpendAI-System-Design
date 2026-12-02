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
