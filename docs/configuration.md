# Configuration Reference

Traccar is highly configurable via the `conf/traccar.xml` file. This document lists common configuration keys found in `org.traccar.config.Keys`.

## 1. Web Interface
| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `web.port` | Integer | `8082` | The TCP port for the web interface and API. |
| `web.path` | String | `./modern` | Path to the web app static files. |
| `web.address` | String | (All) | Network interface to bind to. |

## 2. Database
| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `database.driver` | String | - | JDBC driver class (e.g., `org.h2.Driver`, `com.mysql.cj.jdbc.Driver`). |
| `database.url` | String | - | JDBC connection URL. |
| `database.user` | String | - | Database username. |
| `database.password` | String | - | Database password. |
| `database.maxPoolSize` | Integer | - | HikariCP connection pool size. |

## 3. Server & Networking
| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `server.timeout` | Integer | - | Global connection timeout in seconds. |
| `server.statistics` | String | (Analytics) | URL for anonymous usage statistics. |
| `server.forward` | String | - | URL to forward position data to (e.g., another Traccar instance). |

## 4. Geocoding & Geolocation
| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `geocoder.type` | String | - | Provider: `google`, `nominatim`, `opencage`, etc. |
| `geocoder.key` | String | - | API key for the geocoding provider. |
| `geolocation.type` | String | - | Provider for cell/wifi location: `google`, `mozilla`, `unwired`. |
| `geolocation.key` | String | - | API key for the geolocation provider. |

## 5. Events & Notifications
| Key | Type | Default | Description |
| :--- | :--- | :--- | :--- |
| `event.enable` | Boolean | `true` | Master switch for event generation. |
| `event.overspeed.notRepeat` | Boolean | - | Prevent repeated overspeed events. |
| `notificator.types` | String | - | Comma-separated list of active notificators (e.g., `web,mail,firebase`). |
| `mail.smtp.host` | String | - | SMTP server host. |
| `mail.smtp.port` | Integer | - | SMTP server port. |

## 6. Protocols
Each protocol has its own configuration namespace.
- `<protocol>.port`: The listening port.
- `<protocol>.decoders`: List of decoders to use (if multiple).
- `<protocol>.extended`: Enable extended attribute decoding.
