# Troubleshooting & FAQ

This guide addresses common issues encountered by Traccar users and developers.

## 1. Connection & Connectivity

### My device is not showing up on the map
- **Check Ports**: Ensure the specific protocol port (e.g., 5055 for OsmAnd) is open in your firewall and/or forwarded.
- **Protocol Search**: Verify the device protocol. Check the `logs/tracker-server.log` for "Unknown device" messages.
- **Identifier**: Double-check that the "Unique ID" in Traccar matches exactly what the device sends (check the logs for the raw payload).

### Port conflicts (Address already in use)
- Traccar tries to listen on many ports for various protocols. If another service is using a port (e.g., port 80 or 8082), Traccar will fail to start.
- **Solution**: Edit `traccar.xml` and change the port for the conflicting protocol or the `web.port`.

## 2. Database

### "Connection is not available"
- **Cause**: The database connection pool is exhausted or the database is down.
- **Solution**: Increase `database.maxPoolSize` and check your database logs for slow queries.

### Schema errors during startup
- **Cause**: Liquibase migration failure.
- **Solution**: Traccar uses Liquibase for schema management. Check the `DATABASECHANGELOG` table to see where the migration failed. Never manually edit the schema without updating Liquibase XMLs.

## 3. Web Interface

### Map is blank or tiles are missing
- **Cause**: Invalid map style configuration or network restrictions.
- **Solution**: Check the browser console (F12) for 404 or CORS errors. Verify your map provider keys (Google, Mapbox) in the server settings.

### Changes to translations are not visible
- **Cause**: Browser cache or incorrect JSON format.
- **Solution**: Hard refresh (Ctrl+F5). Ensure the `[lang].json` file is valid JSON using a validator.

## 4. Performance

### Server is slow or crashing with OutOfMemory
- **Cause**: Insufficient heap memory JVM allocation.
- **Solution**: Increase `-Xmx` in your startup script. See the [Performance Tuning Guide](performance.md) for details.
