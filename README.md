copy /Y "%USERPROFILE%\Downloads\backend_cloudwatch.tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_cloudwatch.tf

cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=cw.tfplan
terraform show -no-color cw.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
