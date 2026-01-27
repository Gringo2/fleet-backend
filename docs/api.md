# API Documentation

The Traccar API allows you to programmatically interact with the server. It is a RESTful API built using **JAX-RS** (Jersey).

## 1. OpenAPI Specification

Traccar provides an OpenAPI 3.0 specification file.
- **Location**: `openapi.yaml` in the root of the backend repository.
- **Usage**: You can import this file into tools like [Postman](https://www.postman.com/) or [Swagger UI](https://swagger.io/tools/swagger-ui/) to explore and test the endpoints interactively.

## 2. Authentication

Almost all endpoints require authentication.
- **Session-based**: `POST /api/session` with `email` and `password`. Returns a JSESSIONID cookie.
- **Token-based**: Use the `Authorization: Bearer <token>` header. Tokens can be generated in the web settings.
- **Basic Auth**: `Authorization: Basic <base64 credentials>`.

## 3. Common Endpoints

### Devices
- `GET /api/devices`: List all devices.
- `POST /api/devices`: Create a new device.
- `PUT /api/devices/{id}`: Update a device.
- `DELETE /api/devices/{id}`: Delete a device.

### Positions
- `GET /api/positions`: Get latest positions.
- `GET /api/reports/route`: Get historical positions (requires `deviceId`, `from`, and `to` params).

### WebSocket
- `ws://host:port/api/socket`: Real-time stream of events, positions, and device status.

## 4. Code Structure
- **Resources**: `org.traccar.api.resource` - These classes define the endpoints.
- **Models**: `org.traccar.model` - The request/response objects.
