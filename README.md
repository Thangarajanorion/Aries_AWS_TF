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




C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "permissions_boundary" main.tf variables.tf aep.tfvars
main.tf:76:  permissions_boundary_arn = var.iam_permissions_boundary_arn
main.tf:95:  permissions_boundary_arn = var.iam_permissions_boundary_arn
main.tf:369:  permissions_boundary_arn = var.iam_permissions_boundary_arn
main.tf:422:  permissions_boundary_arn = var.iam_permissions_boundary_arn
main.tf:450:  permissions_boundary_arn = var.iam_permissions_boundary_arn
main.tf:492:  permissions_boundary_arn = var.iam_permissions_boundary_arn
variables.tf:332:variable "iam_permissions_boundary_arn" {
aep.tfvars:71:iam_permissions_boundary_arn = "arn:aws:iam::387340471575:policy/AEPCloudBoundary"

C:\terraform\aries-terraform-aep-pgsql\environments\dev
