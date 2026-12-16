dir C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3*


ren C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_s3.tf.txt backend_s3.tf

cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
del iam.tfplan
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
