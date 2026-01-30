# Stage 1: Build
FROM eclipse-temurin:21-jdk-jammy AS build
WORKDIR /app
COPY . .
# Ensure gradlew is executable
RUN chmod +x gradlew
RUN ./gradlew assemble --no-daemon

# Stage 2: Runtime
FROM eclipse-temurin:21-jre-jammy
WORKDIR /opt/traccar
COPY --from=build /app/target/tracker-server.jar .
COPY --from=build /app/setup/traccar.xml ./conf/
COPY --from=build /app/schema ./schema
COPY --from=build /app/templates ./templates
COPY --from=build /app/entrypoint.sh .
RUN chmod +x entrypoint.sh

# Expose ports
EXPOSE 8082

ENTRYPOINT ["./entrypoint.sh"]
