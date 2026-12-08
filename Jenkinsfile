pipeline {
   agent any
 
   environment {
       APP_NAME = 'flask-student-app'
   }
 
   stages {
 
      stage('Checkout') {
           steps {
               echo 'Source code retrieved from GitHub'
               sh 'ls -la'
           }
       }
 
       stage('Build') {
           steps {
               echo "Building ${env.APP_NAME}"
               sh 'test -f index.html'
               echo 'Build completed successfully'
           }
       }
 
       stage('Test') {
           steps {
               echo 'Running automated tests'
               sh 'chmod +x test.sh'
               sh './test.sh'
           }
       }
 
      stage('Package') {
           steps {
               echo 'Creating application package'
               sh 'tar -czf application.tar.gz index.html about.html test.sh README.md'
           }
       }
   }
 
   post {
 
       success {
           echo 'Pipeline completed successfully'
       }
 
       failure {
           echo 'Pipeline failed'
       }
 
       always {
           echo 'Pipeline execution finished'
       }
   }
}
