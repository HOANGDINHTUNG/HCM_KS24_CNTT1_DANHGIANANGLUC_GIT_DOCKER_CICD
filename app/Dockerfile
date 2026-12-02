FROM gradle:8.10.2-jdk17-alpine AS build
WORKDIR /workspace
COPY build.gradle settings.gradle ./
COPY src ./src
RUN gradle --no-daemon test bootJar

FROM bellsoft/liberica-openjre-alpine:17
WORKDIR /app
RUN addgroup -S -g 1001 shoplite \
    && adduser -S -D -H -u 1001 -G shoplite shoplite
COPY --from=build --chown=1001:1001 /workspace/build/libs/shoplite.jar ./shoplite.jar
USER 1001:1001
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/shoplite.jar"]
