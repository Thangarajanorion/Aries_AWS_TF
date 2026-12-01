he simplest fix is to copy the working one from the old folder (it points to your existing state bucket):

cmd
copy /y C:\terraform\aries-terraform-aep\aries-terraform-aep\environments\dev\backend-aep.hcl backend-aep.hcl
type backend-aep.hcl

type should show:

hcl
bucket       = "aep-demo-aries-tfstate-387340471575"
key          = "aries/aep-demo/terraform.tfstate"
region       = "us-east-2"
...

Then initialise again:

cmd
terraform init -backend-config=backend-aep.hcl -reconfigure
