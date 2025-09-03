pipeline {
    agent any

    stages {
        stage('Terraform Init & Apply') {
            steps {
                withCredentials([aws(credentialsId: 'aws-credentials',
                                    accessKeyVariable: 'AWS_ACCESS_KEY_ID',
                                    secretKeyVariable: 'AWS_SECRET_ACCESS_KEY')]) {
                    sh '''
                        cd terraform

                        # Pass AWS creds from Jenkins into Terraform variables
                        export TF_VAR_aws_access_key=$AWS_ACCESS_KEY_ID
                        export TF_VAR_aws_secret_key=$AWS_SECRET_ACCESS_KEY

                        terraform init
                        terraform plan
                        terraform apply -auto-approve
                    '''
                }
            }
        }
    }
}

