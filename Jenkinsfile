pipeline{
    agent any
    stages{
    
    stage('plan'){
        steps{
            sh'''
            aws sts get-caller-identity
            terraform init
            terraform plan
            terraform apply -auto-approve
            '''
        }
    }
}
environment{
     AWS_DEFAULT_REGION = 'ap-south-1'
     AWS_ACCESS_KEY_ID = credentials('ridhi-access-key21')
     AWS_SECRET_ACCESS_KEY = credentials('ridhi-secret-key21')

}
}
