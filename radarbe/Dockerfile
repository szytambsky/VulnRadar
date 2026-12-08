FROM eclipse-temurin:25-jdk AS builder
WORKDIR /app
COPY build.gradle.kts .
COPY settings.gradle.kts .
COPY gradlew .
COPY gradle ./gradle
COPY src ./src
RUN ./gradlew bootJar --no-daemon

FROM eclipse-temurin:25-jre AS runner
WORKDIR /app
COPY --from=builder /app/build/libs/radarbe-0.0.1-SNAPSHOT.jar ./app.jar
EXPOSE 8080
USER 10001:10001
ENTRYPOINT ["java", "-XX:+UseZGC", "-jar", "app.jar"]