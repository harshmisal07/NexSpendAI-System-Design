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
