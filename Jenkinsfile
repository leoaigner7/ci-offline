pipeline {
  agent any
  stages {
    stage('Test') {
      steps {
        sh 'chmod +x test.sh'
        sh './test.sh'
      }
    }
    stage('Build Docker') {
      steps {
        sh 'docker build -t mvp-image .'
      }
    }
    stage('Save Artifact') {
      steps {
        sh 'docker save mvp-image -o artifact.tar'
        archiveArtifacts artifacts: 'artifact.tar'
      }
    }
  }
}
