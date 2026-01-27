# Advanced Concepts

This guide covers powerful backend features that allow you to extend Traccar's functionality without recompiling the code.

## 1. Computed Attributes (JEXL)

Computed attributes allow you to modify position data or calculate new values dynamically using [JEXL](https://commons.apache.org/proper/commons-jexl/) expressions.

### Context Variables
When writing an expression, the following variables are available:
- `position`: The current position object (e.g., `position.getSpeed()`).
- `device`: The device object associated with the position (e.g., `device.getName()`).
- `last`: The **previous** position object (if available).

### Examples

**1. Ignition Detection based on Speed**
If your device doesn't report ignition, you can calculate it:
```javascript
position.speed > 5.0
```
*Result Type: Boolean (mapped to `ignition` attribute)*

**2. Fuel Consumption Calculation**
Estimate fuel used based on distance:
```javascript
position.attributes.distance * 0.12
```
*Result Type: Number (mapped to `fuelUsed` attribute)*

**3. Alarm on Temperature Drop**
Trigger an alarm if temperature drops significantly compared to the last position:
```javascript
last != null && last.attributes.temp > 0 && position.attributes.temp < 0 ? "lowTemp" : null
```
*Result Type: String (mapped to `alarm` attribute)*

## 2. Notification Templates (Velocity)

Traccar uses [Apache Velocity](https://velocity.apache.org/) for formatting email, SMS, and web notifications.

- **Location**: Templates are stored in the `templates/` directory (configurable via `templates.root` in `traccar.xml`).
- **File Naming**: `[type].vm` (e.g., `deviceOnline.vm`, `alarm.vm`).

### Template Context
The following objects are injected into the template:
- `$user`: The user receiving the notification.
- `$device`: The device generating the event.
- `$position`: The position associated with the event.
- `$event`: The event object itself (time, type).
- `$geofence`: The geofence object (if applicable).
- `$webUrl`: The server URL.

### Example: Customizing Email Subject
Edit `templates/mail/unknown.vm`:
```velocity
#set($subject = "$device.name: Unknown event")
<!DOCTYPE html>
<html>
<body>
Device: $device.name <br>
Time: $dateTool.format("YYYY-MM-dd HH:mm:ss", $event.serverTime) <br>
Location: <a href="$webUrl?eventId=$event.id">Link</a>
</body>
</html>
```

## 3. Position Forwarding

Traccar can forward raw or decoded position data to third-party platforms in real-time.

- **URL**: Configured via `forward.url` in `traccar.xml`.
- **Customization**: You can implement `PositionForwardingHandler` for complex logic or use the default JSON/URL-encoded forwarder.
- **Headers**: Use `forward.header` to pass authentication tokens to the destination server.

## 4. External Authentication (LDAP & OIDC)

For enterprise environments, Traccar supports integration with identity providers.

- **LDAP**: Connect to Active Directory or OpenLDAP by configuring the `ldap.*` keys (server URL, base DN).
- **OpenID Connect (OIDC)**: Allows login via Google, Keycloak, or Okta. Requires configuring `oidc.clientId`, `oidc.clientSecret`, and the discovery URL.

## 5. Extensibility Logic
- **Notificators**: Implemented in `org.traccar.notificators`. To add a new one (e.g., Slack), implement `Notificator` and register it in the config `notificator.types`.
- **Geocoders**: Implemented in `org.traccar.geocoder`. New providers can be added by implementing `Geocoder`.
