# Stage 1: Build the WAR file with Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# Stage 2: Run on Apache Tomcat 9
FROM tomcat:9.0-jdk17-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=build /app/target/HostelManagementSystem.war /usr/local/tomcat/webapps/HostelManagementSystem.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
