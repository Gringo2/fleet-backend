# Project Structure - Traccar Backend

This document outlines the organization of the Traccar backend source code.

## Package Overview (`org.traccar`)

```mermaid
graph TD
    Device[GPS Device] -->|TCP/UDP| Netty[Netty Server]
    Netty --> Decoders[Protocol Decoders]
    Decoders -->|Position Object| Handler[BaseDataHandler]
    Handler -->|Filter/Geocode| Storage[DatabaseStorage]
    Storage -->|SQL| DB[(Database)]
    Storage -->|Update| Broadcast[BroadcastService]
    Broadcast -->|WebSocket| Web[Web Interface]
    
    subgraph "Core Server (org.traccar)"
    Netty
    Decoders
    Handler
    Storage
    Broadcast
    end
```

### Event Processing Flow

```mermaid
graph LR
    P[Position] -->|Analyze| Engine[Event Engine]
    Engine -->|Detect| E{Event Type?}
    E -->|Geofence| G[Geofence Event]
    E -->|Overspeed| S[Speed Event]
    E -->|Maintenance| M[Maintenance Event]
    G & S & M -->|Forward| N[Notificators]
    N -->|Send| SMS[SMS/Email/Web]
    N -->|Push| Firebase
```

- **`api/`**: REST API endpoints (Jersey resources) and security filters.
- **`protocol/`**: Over 600 protocol decoders and encoders for GPS devices.
- **`model/`**: POJO models reflecting the database schema (Device, Position, User, etc.).
- **`storage/`**: Database abstraction layer and query builders.
- **`handler/`**: Netty pipeline handlers for filtering and enriching tracking data.
- **`geocoder/`**: Integration with various reverse geocoding providers.
- **`notificators/`**: Handlers for sending notifications via Email, SMS, Firebase, etc.
- **`reports/`**: Logic for generating Excel and PDF tracking reports.
- **`broadcast/`**: Real-time message broadcasting using WebSockets and optionally Redis.

## Core Management

- **`Main.java`**: Application starting point.
- **`MainModule.java`**: Guice configuration and dependency wiring.
- **`ServerManager.java`**: Lifecycle management for individual protocol servers.
- **`WebServer.java`**: Initialization and configuration of the Jetty web server.
