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
        US_FW_HOST       = '192.168.1.15'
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
                    withCredentials([
                        usernamePassword(
                            credentialsId: 'panos-us-creds',
                            usernameVariable: 'PANOS_USERNAME',
                            passwordVariable: 'PANOS_PASSWORD'
                        )
                    ]) {
                        withEnv(["PANOS_HOSTNAME=${env.US_FW_HOST}"]) {
                            sh 'terraform plan -var-file="terraform.tfvars" -out=us.tfplan'
                        }
                    }
                }
            }
        }

        stage('Terraform Apply & Commit (US)') {
            steps {
                dir('environments/us') {
                    withCredentials([
                        usernamePassword(
                            credentialsId: 'panos-us-creds',
                            usernameVariable: 'PANOS_USERNAME',
                            passwordVariable: 'PANOS_PASSWORD'
                        )
                    ]) {
                        withEnv(["PANOS_HOSTNAME=${env.US_FW_HOST}"]) {
                            sh 'terraform apply -auto-approve us.tfplan'
                        }
                    }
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