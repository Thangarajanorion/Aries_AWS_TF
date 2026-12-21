cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
findstr /n /c:"variable \"permissions_boundary_arn\"" variables.tf
aws s3 ls s3://aep-demo-aries-incidents-bucket/ --region us-east-2
findstr /n /c:"hashicorp/aws" /c:"version" versions.tf providers.tf main.tf


environments\dev\osi_pipeline.tf
environments\dev\lambda\kb_embed\lambda_function.py

terraform init -upgrade
terraform validate
terraform plan -var-file=aep.tfvars -target=aws_osis_pipeline.knowledge -target=aws_osis_pipeline.incidents -out=osi.tfplan
terraform show -no-color osi.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"

aws osis stop-pipeline --pipeline-name aep-demo-aries-knowledge --region us-east-2
aws osis stop-pipeline --pipeline-name aep-demo-aries-incidents --region us-east-2



powershell -command "Expand-Archive -Path \"$env:USERPROFILE\Downloads\aries-osi-pipeline.zip\" -DestinationPath 'C:\terraform\aries-terraform-aep-pgsql\environments\dev' -Force"

dir C:\terraform\aries-terraform-aep-pgsql\environments\dev\osi_pipeline.tf
dir C:\terraform\aries-terraform-aep-pgsql\environments\dev\lambda\kb_embed\lambda_function.py


type versions.tf

findstr /n /c:"variable \"permissions_boundary_arn\"" variables.tf
aws s3 ls s3://aep-demo-aries-incidents-bucket/ --region us-east-2
