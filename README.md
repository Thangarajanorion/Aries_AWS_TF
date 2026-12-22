copy /Y "%USERPROFILE%\Downloads\backend_cloudwatch.tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_cloudwatch.tf
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform plan -var-file=aep.tfvars -target=module.iam -out=cw2.tfplan
terraform show -no-color cw2.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
