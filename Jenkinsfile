pipeline {
    agent any

    environment {
        IMAGE = "counter-app"
        CONTAINER = "counter-container"
    }

    stages {

        stage('Checkout') {
            steps {
                git 'https://github.com/mlgokulkanna-cpu/gaurav.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $IMAGE .'
            }
        }

        stage('Stop Old Container') {
            steps {
                sh '''
                docker stop $CONTAINER || true
                docker rm $CONTAINER || true
                '''
            }
        }

        stage('Run Container') {
            steps {
                sh '''
                docker run -d \
                  --name $CONTAINER \
                  -v counter-data:/data \
                  $IMAGE
                '''
            }
        }
    }

    post {
        success {
            echo "Deployment Successful 🚀"
        }
        failure {
            echo "Build Failed ❌"
        }
    }
}