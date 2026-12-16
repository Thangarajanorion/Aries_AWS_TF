cd C:\terraform\aries-terraform-aep-pgsql\modules\iam
copy /Y "%USERPROFILE%\Downloads\backend_bedrock.tf" backend_bedrock.tf
cd ..\..\environments\dev
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"KnowledgeBase" /c:"Plan:"


terraform apply iam.tfplan
