# API Documentation - Pradna Backend

## Base URL
```
http://localhost:8080
```

## API Endpoints

### 1. Hello Endpoint
Get greeting message and backend information.

**Endpoint**: `GET /api/hello`

**Response**: 
```json
{
  "message": "Hello from Pradna Backend!",
  "timestamp": "2026-02-18T12:00:00",
  "status": "success",
  "data": {
    "project": "Pradna",
    "version": "1.0.0",
    "framework": "Spring Boot 3.2",
    "description": "Full-stack application with Java backend and Vue.js frontend"
  }
}
```

**Example Request**:
```bash
curl -X GET http://localhost:8080/api/hello
```

---

### 2. Health Check Endpoint
Check if the backend is running and healthy.

**Endpoint**: `GET /api/health`

**Response**:
```json
{
  "status": "UP",
  "message": "Backend is running successfully"
}
```

**Example Request**:
```bash
curl -X GET http://localhost:8080/api/health
```

---

### 3. Info Endpoint
Get application information and system details.

**Endpoint**: `GET /api/info`

**Response**:
```json
{
  "application": "Pradna API",
  "version": "1.0.0",
  "environment": "development",
  "java_version": "11.0.15",
  "os_name": "Mac OS X"
}
```

**Example Request**:
```bash
curl -X GET http://localhost:8080/api/info
```

---

## HTTP Status Codes

| Code | Description |
|------|-------------|
| 200 | OK - Request successful |
| 201 | Created - Resource created |
| 400 | Bad Request - Invalid input |
| 401 | Unauthorized - Authentication required |
| 403 | Forbidden - Access denied |
| 404 | Not Found - Resource not found |
| 500 | Internal Server Error |

## Error Response Format

When an error occurs, the response will follow this format:

```json
{
  "status": "error",
  "message": "Description of the error",
  "timestamp": "2026-02-18T12:00:00"
}
```

## CORS Headers

The API accepts requests from the following origins:
- `http://localhost:3000` (npm dev server)
- `http://localhost:5173` (Vite dev server)

**Allowed Methods**: GET, POST, PUT, DELETE, OPTIONS

## Rate Limiting

Currently, no rate limiting is implemented. This should be added for production.

## Authentication (Future)

When authentication is implemented:
- All requests will require a Bearer token
- Token should be passed in the Authorization header

```bash
curl -X GET http://localhost:8080/api/protected \
  -H "Authorization: Bearer YOUR_TOKEN"
```

## Request/Response Format

### JSON Content-Type
All API requests and responses use `application/json` content type.

**Request Header**:
```
Content-Type: application/json
```

**Response Header**:
```
Content-Type: application/json
```

## Testing API Endpoints

### Using cURL

```bash
# Health check
curl -X GET http://localhost:8080/api/health

# Get hello message
curl -X GET http://localhost:8080/api/hello

# Application info
curl -X GET http://localhost:8080/api/info
```

### Using Postman

1. Create a new request
2. Set method to GET
3. Set URL to `http://localhost:8080/api/hello`
4. Click Send

### Using JavaScript/Fetch

```javascript
// Health check
fetch('http://localhost:8080/api/health')
  .then(response => response.json())
  .then(data => console.log(data))
  .catch(error => console.error('Error:', error));

// With error handling
async function fetchHealth() {
  try {
    const response = await fetch('http://localhost:8080/api/health');
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }
    const data = await response.json();
    console.log(data);
  } catch (error) {
    console.error('Error:', error);
  }
}
```

## API Versioning

The current API version is `v1`. Future versions will use versioning:
- `GET /api/v1/hello`
- `GET /api/v2/hello`

## Pagination (Future)

When pagination is implemented:

```
GET /api/users?page=1&size=10&sort=id,desc
```

Response will include:
```json
{
  "content": [...],
  "page": 1,
  "size": 10,
  "total": 100,
  "totalPages": 10
}
```

## Filtering (Future)

Query parameters can be used for filtering:

```
GET /api/users?status=active&role=admin
```

## Sorting (Future)

Sort results using the sort parameter:

```
GET /api/users?sort=name,asc&sort=createdDate,desc
```

## Webhook Support (Future)

When webhooks are implemented, they will allow event notifications.

## API Changelog

### v1.0.0 (Current)
- Initial release
- Hello endpoint
- Health check endpoint
- Application info endpoint

### Future Versions
- User management endpoints
- Authentication/Authorization
- Rate limiting
- API versioning
- Webhook support

## Support & Documentation

For more information:
- View [Setup Guide](SETUP_GUIDE.md) for setup instructions
- View [Development Guide](DEVELOPMENT.md) for adding features
- Check backend code for implementation details

## Example Complete Flow

```bash
#!/bin/bash

# 1. Check if backend is healthy
curl -s http://localhost:8080/api/health

# 2. Get application info
curl -s http://localhost:8080/api/info

# 3. Get hello message
curl -s http://localhost:8080/api/hello | jq '.'

# Pretty print with jq
curl -s http://localhost:8080/api/hello | jq '.data'
```

---

**Last Updated**: February 18, 2026
**API Version**: 1.0.0

