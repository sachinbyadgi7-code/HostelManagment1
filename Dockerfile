FROM tomcat:9.0-jdk17-temurin-alpine
RUN rm -rf /usr/local/tomcat/webapps/*
COPY target/HostelManagementSystem.war /usr/local/tomcat/webapps/HostelManagementSystem.war
EXPOSE 8080
