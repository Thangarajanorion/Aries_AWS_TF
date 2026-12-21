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



C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color osi.tfplan | findstr /c:"will be" /c:"must be replaced"
  # aws_cloudwatch_log_group.osi will be created
  # aws_iam_role.kb_embed_lambda will be created
  # aws_iam_role.osi_pipeline will be created
  # aws_iam_role_policy.osi_pipeline will be created
  # aws_iam_role_policy_attachment.kb_embed_basic will be created
  # aws_lambda_function.kb_embed will be created
  # aws_osis_pipeline.incidents will be created
  # aws_osis_pipeline.knowledge will be created
  # aws_security_group.osi_pipeline will be created

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
