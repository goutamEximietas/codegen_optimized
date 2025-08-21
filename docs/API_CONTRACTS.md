# API Contracts

## Orders API
- GET /api/v1/orders/{orderId}
  - Retrieves order details.
  - Requires authentication and RBAC enforcement.

## Inventory API
- GET /api/v1/inventory/{itemId}
  - Retrieves inventory availability.
  - Rate limiting applies; frontend handles errors gracefully.

## Order Submission API
- POST /api/v1/orders
  - Submits new orders.
  - Requires OAuth2 token.
  - Supports idempotency via clientRequestId header.

## Authentication API
- OAuth2 token endpoints for login, refresh, and logout.
