pipeline {
    agent any

    options {
        buildDiscarder(logRotator(numToKeepStr: '20'))
        disableConcurrentBuilds()
    }

    triggers {
        pollSCM('H/2 * * * *')
    }

    environment {
        TF_IN_AUTOMATION = 'true'
        TF_INPUT         = 'false'
        TF_CLI_ARGS      = '-no-color'
    }

    stages {
        stage('Checkout Repository') {
            steps {
                checkout scm
            }
        }

        stage('Terraform Init & Validate (US)') {
            steps {
                dir('environments/us') {
                    sh 'terraform init -upgrade'
                    sh 'terraform validate'
                }
            }
        }

        stage('Terraform Plan (US)') {
            steps {
                dir('environments/us') {
                    sh 'terraform plan -var-file="terraform.tfvars" -out=us.tfplan'
                }
            }
        }

        stage('Terraform Apply & Commit (US)') {
            steps {
                dir('environments/us') {
                    sh 'terraform apply -auto-approve us.tfplan'
                }
            }
        }
    }

    post {
        always {
            dir('environments/us') {
                sh 'rm -f us.tfplan'
            }
        }
    }
}