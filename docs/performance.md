# Performance & Tuning Guide

Traccar is designed to handle thousands of devices on a single server, but achieving high concurrency requires proper tuning.

## 1. Java Virtual Machine (JVM)

Allocating sufficient memory is the first step.
- **Heap Size**: Set `-Xmx` based on device count. A rule of thumb is 1GB per 5000-10000 devices, but this varies wildly with protocol complexity.
- **Garbage Collection**: G1GC is recommended (`-XX:+UseG1GC`) for better latency.

## 2. Netty Threading

Traccar uses Netty for asynchronous networking.
- `server.nettyBossThreads`: Handles incoming connections. Default is 1, which is usually sufficient.
- `server.nettyThreads`: Worker threads for decoding data. Default is `CPU Cores * 2`. If you have high CPU usage, increasing this won't help; you need more cores or fewer devices.

## 3. Database Connection Pool (HikariCP)

The connection pool size (`database.maxPoolSize`) defaults to 10.
- **Small Deployments**: 10 is enough.
- **High Concurrency**: Increase to 2050 if you see "Connection is not available" errors.
- **Warning**: Increasing this too much can degrade performance due to context switching and database lock contention.

## 4. Optimization Tips

- **Disable Unused Protocols**: If you only use a few device types, disable others to reduce startup time and memory footprint (though Netty handlers are lazy-loaded, metadata still takes space).
- **Filter Invalid Positions**: Use `filter.duplicate` and `filter.distance` to avoid writing useless data to the database.
- **ReadOnly Replica**: For heavy reporting, configure a read-only database replica to offload SELECT queries (requires custom configuration).
