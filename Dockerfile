FROM maven:3.9.9-eclipse-temurin-23

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

EXPOSE 8080

CMD ["java", "-jar", "target/multas-0.0.1-SNAPSHOT.jar"]