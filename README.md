e zip, and yours has the AEP values.

2. Add these lines to aep.tfvars:

hcl
iam_permissions_boundary_arn = "arn:aws:iam::387340471575:policy/AEPCloudBoundary"

and make sure this one is set:

hcl
interface_endpoint_services = []

3. Plan:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -out=aep.tfplan

Check:

0 to de
