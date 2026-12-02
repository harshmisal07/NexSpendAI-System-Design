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
