pipeline {
    agent any

    stages {
        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }

        stage('Build & Package WAR') {
            steps {
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Rebuild & Redeploy Docker Container') {
            steps {
                sh '''
                    rm -rf ./tomcat9-dist
                    cp -r /opt/tomcat9 ./tomcat9-dist
                    cat << 'EOF' > Dockerfile.jenkins
FROM eclipse-temurin:21-jre-alpine
COPY tomcat9-dist /opt/tomcat9
RUN rm -rf /opt/tomcat9/webapps/*
COPY target/HostelManagementSystem.war /opt/tomcat9/webapps/HostelManagementSystem.war
EXPOSE 8081
CMD ["/opt/tomcat9/bin/catalina.sh", "run"]
EOF
                    docker build -f Dockerfile.jenkins -t hostel-app:v1 .
                    rm -rf ./tomcat9-dist Dockerfile.jenkins
                    docker rm -f hostel-container || true
                    docker run -d --name hostel-container --restart unless-stopped --network host hostel-app:v1
                '''
            }
        }

        stage('Health Check') {
            steps {
                sh 'sleep 5 && curl -f http://localhost:8081/HostelManagementSystem/ > /dev/null'
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline & Health Check Passed: hostel-container is live!'
        }
    }
}
