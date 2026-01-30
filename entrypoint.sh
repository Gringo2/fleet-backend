#!/bin/sh

# Default to H2 if no DATABASE_URL is provided
if [ -n "$DATABASE_URL" ]; then
    echo "Configuring PostgreSQL from DATABASE_URL..."
    
    # Parse DATABASE_URL: postgres://user:password@host:port/database
    USER_PASS=$(echo $DATABASE_URL | sed -e 's|.*://\([^@]*\)@.*|\1|')
    DB_USER=$(echo $USER_PASS | cut -d: -f1)
    DB_PASS=$(echo $USER_PASS | cut -d: -f2)
    
    HOST_PORT_DB=$(echo $DATABASE_URL | sed -e 's|.*@\([^?]*\).*|\1|')
    HOST_PORT=$(echo $HOST_PORT_DB | cut -d/ -f1)
    DB_HOST=$(echo $HOST_PORT | cut -d: -f1)
    DB_PORT=$(echo $HOST_PORT | cut -d: -f2)
    [ "$DB_PORT" = "$DB_HOST" ] && DB_PORT=5432 # Default port if not specified
    
    DB_NAME=$(echo $HOST_PORT_DB | cut -d/ -f2)

    mkdir -p conf
    cat > conf/traccar.xml <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE properties SYSTEM 'http://java.sun.com/dtd/properties.dtd'>
<properties>
    <entry key='database.driver'>org.postgresql.Driver</entry>
    <entry key='database.url'>jdbc:postgresql://$DB_HOST:$DB_PORT/$DB_NAME</entry>
    <entry key='database.user'>$DB_USER</entry>
    <entry key='database.password'>$DB_PASS</entry>
    <entry key='web.port'>8082</entry>
    <entry key='web.path'>./modern</entry>
</properties>
EOF
else
    echo "No DATABASE_URL found, using default H2 configuration."
fi

exec java -Xmx512m -jar tracker-server.jar conf/traccar.xml
