pipeline{
    stages{
        stage('Tools'){
            steps{

            }
    }
    
    stage('plan'){
        steps{
            sh'''
            cd ec2-tools
            terraform init
            terraform plan
            '''
        }
    }
}