#  Build the application 
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app

# 1. Copy only the pom.xml to download dependencies 
COPY pom.xml .
RUN mvn dependency:go-offline -B

# 2. Copy the source code and build the application
COPY src ./src
RUN mvn clean package -DskipTests

#  Create the runtime image
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

#  Create a non-root user for security
RUN addgroup --system spring && adduser --system spring --ingroup spring
USER spring:spring

#  Copy the JAR from the build stage
COPY --from=build /app/target/*.jar app.jar

#  Optimize JVM settings for container environments
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]