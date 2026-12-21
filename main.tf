copy /Y "%USERPROFILE%\Downloads\cost_export_bucket.tf" C:\terraform\aries-terraform-aep-pgsql\environments\dev\cost_export_bucket.tf
copy /Y "%USERPROFILE%\Downloads\backend_s3.tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf


cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
findstr /n /c:"variable \"tags\"" variables.tf



terraform validate
terraform plan -var-file=aep.tfvars -target=aws_s3_bucket.cost_export -target=aws_s3_bucket_ownership_controls.cost_export -target=aws_s3_bucket_server_side_encryption_configuration.cost_export -target=aws_s3_bucket_policy.cost_export -target=module.iam -out=cost.tfplan
terraform show -no-color cost.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"



C:\terraform\aries-terraform-aep-pgsql\environments\dev>set AWS_CA_BUNDLE=C:\terraform\corp-ca-bundle.pem

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bcm-data-exports list-exports --region us-east-1

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the ListExports operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bcm-data-exports:ListExports on resource: arn:aws:bcm-data-exports:us-east-1:387340471575:/ListExports because no identity-based policy allows the bcm-data-exports:ListExports action

C:\terraform\aries-terraform-aep-pgsql\environments\dev>copy /Y "%USERPROFILE%\Downloads\cost_export_bucket.tf" C:\terraform\aries-terraform-aep-pgsql\environments\dev\cost_export_bucket.tf
        1 file(s) copied.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>copy /Y "%USERPROFILE%\Downloads\backend_s3.tf" C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf
        1 file(s) copied.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /c:"variable \"tags\"" variables.tf
29:variable "tags" {

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
