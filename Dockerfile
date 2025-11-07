################################################################################
#  Multi-Stage Dockerfile for Spring Boot Application with Nexus Deployment
#  Designed and Developed by: @sak_shetty
#
#  Stage 1: Build & deploy JAR to Nexus
#  Stage 2: Create lightweight runtime image with OpenJDK 17
##########################################################################
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY target/spring_app_sak-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8085
ENTRYPOINT ["java","-jar","app.jar"]

