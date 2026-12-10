
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY target/Calculator-0.0.1-SNAPSHOT.jar calculator.jar

ENTRYPOINT ["java", "-jar", "calculator.jar"]
