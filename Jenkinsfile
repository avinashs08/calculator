
pipeline {
    agent any

    tools {
        jdk 'JDK25'
        maven 'Maven3'
    }

    environment {
        DOCKER_IMAGE = 'avinashs08/calculator'
        IMAGE_TAG = 'v1'
    }

    stages {

        // Stage 1: Checkout code from GitHub
        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/avinashs08/calculator.git'
            }
        }

        // Stage 2: Compile Java code
        stage('Compile') {
            steps {
                bat 'mvn clean compile'
            }
        }

        // Stage 3: Execute JUnit test cases
        stage('Test') {
            steps {
                bat 'mvn test'
            }
        }

        // Stage 4: Generate JAR file
        stage('Package') {
            steps {
                bat 'mvn package'
            }
        }

        // Stage 5: Build Docker image
        stage('Docker Build') {
            steps {
                bat 'docker build -t %DOCKER_IMAGE%:%IMAGE_TAG% .'
            }
        }

        // Stage 6: Login to Docker Hub
        stage('Docker Login') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub-credentials',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASS'
                    )
                ]) {
                    bat 'docker login -u %DOCKER_USER% --password-stdin'
                }
            }
        }

        // Stage 7: Push Docker image
        stage('Docker Push') {
            steps {
                bat 'docker push %DOCKER_IMAGE%:%IMAGE_TAG%'
            }
        }
    }

    post {
        success {
            echo 'SUCCESS: Calculator image pushed to Docker Hub!'
        }

        failure {
            echo 'FAILED: Please check Jenkins Console Output.'
        }

        always {
            bat 'docker logout'
        }
    }
}
