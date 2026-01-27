# Caching Architecture

Traccar uses a sophisticated in-memory caching system to handle real-time tracking of thousands of devices with minimal database load.

## 1. The `CacheManager`

The `CacheManager` (`org.traccar.session.cache`) is a singleton service that maintains the live state of the system.

### Key Responsibilities
- **Live Positions**: Stores the most recent `Position` for every active device.
- **Reference Management**: Tracks which objects (e.g., users, geofences) are connected to which devices.
- **Lazy Loading**: Devices and their related data are loaded into cache only when the device sends a packet or a user requests its state.

## 2. Invalidation & Sync

The cache must stay synchronized with the database and with other Traccar nodes (in a clustered environment).

- **Broadcast Service**: When an object is updated via the API, the `BroadcastService` notifies all nodes to invalidate or update their local cache.
- **Permission Changes**: If a user is unlinked from a device, the cache is immediately updated to ensure security is enforced in real-time.

## 3. Data Structures

- **CacheGraph**: A graph-based structure that maintains many-to-many relationships (e.g., User -> Device, Device -> Geofence).
- **WeakValueMap**: Used in some areas to prevent memory leaks by allowing the garbage collector to reclaim unused objects.

## 4. Performance Implications

- **Memory Usage**: The cache size scales with the number of *active* devices. Each active device consumes a few kilobytes of heap memory.
- **Speed**: Most API requests (e.g., `GET /api/positions`) are served entirely from memory, resulting in sub-millisecond response times.
