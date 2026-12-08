def awsCreds = [usernamePassword(
    credentialsId: 'aws-creds',
    usernameVariable: 'AWS_ACCESS_KEY_ID',
    passwordVariable: 'AWS_SECRET_ACCESS_KEY'
)]

pipeline {
    agent any

    parameters {
        choice(name: 'TARGET_ENV', choices: ['dev', 'stg', 'prod'], description: 'Environment')
        choice(name: 'ACTION', choices: ['apply', 'destroy'], description: 'What to do')
    }

    environment {
        AWS_DEFAULT_REGION = 'us-east-1'   // غيّريها لريجنك
    }

    stages {
        stage('Init') {
            steps {
                withCredentials(awsCreds) {
                    sh 'terraform init -input=false'
                }
            }
        }

        stage('Select Workspace') {
            steps {
                withCredentials(awsCreds) {
                    sh 'terraform workspace select ${TARGET_ENV} || terraform workspace new ${TARGET_ENV}'
                }
            }
        }

        stage('Plan') {
            steps {
                withCredentials(awsCreds) {
                    sh '''
                        if [ "$ACTION" = "destroy" ]; then
                            terraform plan -destroy -input=false -var-file=${TARGET_ENV}.tfvars -out=tfplan
                        else
                            terraform plan -input=false -var-file=${TARGET_ENV}.tfvars -out=tfplan
                        fi
                    '''
                }
            }
        }

        stage('Approval') {
            steps {
                timeout(time: 15, unit: 'MINUTES') {
                    input message: "Review the plan above. ${params.ACTION} on ${params.TARGET_ENV}?", ok: 'Approve'
                }
            }
        }

        stage('Apply') {
            steps {
                withCredentials(awsCreds) {
                    sh 'terraform apply -input=false -auto-approve tfplan'
                }
            }
        }
    }
}
