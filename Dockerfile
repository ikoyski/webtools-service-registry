FROM eclipse-temurin:21-jre-jammy
ENV SPRING_PROFILES_ACTIVE=homelab
EXPOSE 8188
ADD target/*.jar app.jar
ENTRYPOINT ["java", "-jar", "/app.jar"]
