pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                // For example: sh 'npm install' or sh 'mvn compile'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                // For example: sh 'npm test' or sh 'mvn test'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed'
        }
    }
}