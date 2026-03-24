# Use a slim, secure Java 17 Runtime
FROM eclipse-temurin:17-jre-jammy

#  Security
RUN addgroup --system spring && adduser --system spring --ingroup spring
USER spring:spring

WORKDIR /app

#  Copy the artifact 
COPY target/*.jar app.jar

# 3. Optimized JVM settings for containers
ENTRYPOINT ["java", "-XX:+UseContainerSupport", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]