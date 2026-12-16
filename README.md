cd C:\terraform\aries-terraform-aep-pgsql\modules\iam
copy main.tf main.tf.bak
copy /Y "%USERPROFILE%\Downloads\main.tf" main.tf
copy /Y "%USERPROFILE%\Downloads\backend_s3.tf" backend_s3.tf


cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n "backend_s3_attach frontend_s3_attach" *.tf


cd environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"


