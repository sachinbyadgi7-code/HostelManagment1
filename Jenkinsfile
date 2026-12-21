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
                sh 'mvn clean package'
            }
        }

        stage('Deploy to Tomcat 9') {
            steps {
                sh 'cp target/HostelManagementSystem.war /opt/tomcat9/webapps/'
            }
        }
    }

    post {
        success {
            echo 'HostelManagementSystem deployed successfully to Tomcat 9 on port 8081!'
        }
    }
}
