pipeline{
    agent any
    stages{
    
    stage('plan'){
        steps{
            sh'''
            terraform init
            terraform plan
            terraform apply -auto-approve
            '''
        }
    }
}
}