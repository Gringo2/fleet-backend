# Security & Permissions Overview

This document summarizes the authentication and authorization mechanisms used in the Traccar backend.

## 1. Authentication

Traccar supports multiple authentication methods:
- **Email/Password**: Standard login via `/api/session`.
- **User Tokens**: Permanent or temporary tokens generated via `/api/session/token`.
- **OpenID Connect (OIDC)**: Integration with external identity providers (Google, Keycloak, etc.).
- **LDAP**: Integration with active directory or other LDAP servers.

### Authentication Flow

```mermaid
sequenceDiagram
    participant C as Client
    participant F as SecurityFilter
    participant API as SessionResource
    participant DB as Database
    
    C->>F: Request /api/session (Basic Auth)
    F->>F: Decode Credentials
    F->>DB: Validate User
    DB-->>F: User Object
    F->>C: Set-Cookie: JSESSIONID
    
    C->>API: GET /api/session (Cookie)
    API->>DB: Get User Permission
    API-->>C: User & Token
```

### Security Context
The `SecurityRequestFilter` intercepts incoming API requests and populates the `SecurityContext` with a `UserPrincipal`. Resources can access the current user ID via `getUserId()` in `BaseResource`.

## 2. Authorization (Permissions)

Traccar uses a centralized `PermissionsService` to control data access. Permission is usually checked based on relationships in the database (e.g., a User has access to a Device).

### Relationship-based Permissions
Most entities have a many-to-many relationship (Permissions). For example:
- **User -> Device**: Which devices a user can see.
- **User -> Group**: Which groups a user manages.
- **Device -> Geofence**: Which geofences apply to a device.

### In-Code Permission Checks
Always perform permission checks before performing actions:

```java
// Example from DeviceResource.java
permissionsService.checkPermission(Device.class, getUserId(), deviceId);
```

### Admin vs. User
- **Admin**: Has full access to all objects and system-wide settings.
- **Manager**: Can manage a subset of users and their associated devices/groups.
- **User**: Can only see and manage objects they have been granted permission to.

## 3. Data Security
- **API Security**: All management endpoints require authentication (except login/register).
- **Storage Filters**: The `DatabaseStorage` builder automatically includes permission filters in many queries to ensure users only retrieve data they are authorized to see.
