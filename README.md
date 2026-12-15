cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"titan" /c:"Plan:"


terraform apply iam.tfplan
