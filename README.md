set PATH=%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform init -backend-config=backend-aep.hcl -reconfigure
terraform validate
terraform plan -var-file=aep.tfvars -out=aep.tfplan
