pipeline {
    agent any

    environment {
        // Change this according to your system setup
        CATALINA_HOME = "C:\\apache-tomcat-9.0.XX"  // Path to your Tomcat
    }

    stages {
        stage('Checkout Code') {
            steps {
                echo "Pulling source code from GitHub..."
                git branch: 'main', url: 'https://github.com/mehek89/student-profile1.git'
            }
        }

        stage('Build with Maven') {
            steps {
                echo "Building the application using Maven..."
                bat 'mvn clean package'
            }
        }

        stage('Deploy to Tomcat') {
            steps {
                echo "Deploying WAR to Tomcat using Deploy to Container plugin..."
                deploy adapters: [tomcat9(credentialsId: 'tomcat-creds', 
                                          path: '', 
                                          url: 'http://localhost:8081')],
                       contextPath: 'student-profile',
                       war: 'target/student-profile.war'
            }
        }
    }

    post {
        success {
            echo "🎉 Deployment successful! Visit http://localhost:8081/student-profile"
        }
        failure {
            echo "❌ Build or Deployment failed. Check console output."
        }
    }
}
