copy /Y "%USERPROFILE%\Downloads\cost_export_bucket.tf" C:\terraform\aries-terraform-aep-pgsql\environments\dev\cost_export_bucket.tf
copy /Y "%USERPROFILE%\Downloads\backend_s3.tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf


cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
findstr /n /c:"variable \"tags\"" variables.tf



terraform validate
terraform plan -var-file=aep.tfvars -target=aws_s3_bucket.cost_export -target=aws_s3_bucket_ownership_controls.cost_export -target=aws_s3_bucket_server_side_encryption_configuration.cost_export -target=aws_s3_bucket_policy.cost_export -target=module.iam -out=cost.tfplan
terraform show -no-color cost.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
