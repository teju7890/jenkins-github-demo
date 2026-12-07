pipeline {
   agent any
 
   stages {
 
      stage('Checkout') {
           steps {
               echo 'Source code is available in workspace'
               sh 'ls -la'
           }
       }
 
       stage('Build') {
           steps {
               echo 'Building HTML application'
               sh 'test -f index.html'
               echo 'Application file verified'
           }
       }
 
       stage('Test') {
           steps {
               echo 'Testing application files'
               sh 'grep -q "html" index.html'
               echo 'Application test successful'
           }
       }
 
      stage('Package') {
           steps {
               echo 'Preparing application package'
               sh 'tar -czf application.tar.gz index.html README.md about.html'
           }
       }
   }
 
   post {
       success {
           echo 'Pipeline completed successfully'
       }
 
       failure {
           echo 'Pipeline execution failed'
       }
 
       always {
           echo 'Pipeline execution finished'
       }
   }
}
 
