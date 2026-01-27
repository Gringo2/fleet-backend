# Database & Persistence Guide

This document explains how Traccar manages data persistence and schema updates.

## 1. Schema Management (Liquibase)

Traccar uses **Liquibase** to manage database migrations. This allows the server to automatically create and update its own database schema across different versions.

- **Changelogs**: Located in the `schema/` directory.
- **Initialization**: On startup, Traccar checks the `DATABASECHANGELOG` table and applies any missing changes in order.
- **Customization**: If you need to add custom columns, create a new XML changelog file in `schema/` and include it in `changelog-master.xml`.

## 2. Persistence Layer (`DatabaseStorage`)

Unlike many applications that use JPA or Hibernate, Traccar uses a custom, high-performance database abstraction layer.

- **Primary Class**: `org.traccar.storage.DatabaseStorage`.
- **Logic**: It dynamically builds SQL queries based on class annotations (`@StorageName`, `@StorageIgnore`).
- **Mapping**: Data is mapped to/from model objects (in `org.traccar.model`) using reflection and Jackson for attribute blobs (stored as JSON in some databases).

```mermaid
erDiagram
    tc_users ||--o{ tc_user_device : "has permission"
    tc_devices ||--o{ tc_user_device : "is owned by"
    tc_devices ||--o{ tc_positions : "has many"
    tc_devices ||--|| tc_events : "generates"
    tc_groups ||--o{ tc_device_group : "groups"
    
    tc_users {
        int id PK
        string email
        string password
        boolean admin
    }

    tc_devices {
        int id PK
        string name
        string uniqueId
        int positionId FK
    }

    tc_positions {
        int id PK
        int deviceId FK
        datetime fixTime
        double latitude
        double longitude
        double speed
    }
```

### Key Features:
- **Object Retrieval**: `storage.getObjects(clazz, request)` builds a SELECT query with complex filters.
- **Permissions Support**: Built-in support for checking user/device/group permissions during database queries.
- **Database Abstraction**: `QueryBuilder` handles the specific syntax for MySQL, PostgreSQL, H2, and SQL Server (e.g., handling LIMIT vs OFFSET).

## 3. Storage Requests

The `org.traccar.storage.query` package provides a DSL for building storage queries:

```java
Request request = new Request(
    new Columns.All(),
    new Condition.Equals("id", deviceId)
);
Device device = storage.getObject(Device.class, request);
```

### Columns & Conditions
- **Columns**: `Columns.All()`, `Columns.Include("name")`, `Columns.Exclude("attributes")`.
- **Conditions**: `Equals`, `NotEquals`, `And`, `Or`, `Permission`, `LatestPositions`.
