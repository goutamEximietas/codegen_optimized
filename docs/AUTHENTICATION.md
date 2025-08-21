# Authentication Flows

## OAuth2 Integration
- Users authenticate via OAuth2 authorization code flow.
- Access tokens are stored securely.
- Axios interceptors attach tokens to API requests.

## JWT Handling
- JWT tokens are validated on each request.
- Token refresh is handled silently to maintain session.

## Security Considerations
- Tokens stored in secure HTTP-only cookies or secure storage.
- Protection against XSS and CSRF attacks.
- All communication over HTTPS.
