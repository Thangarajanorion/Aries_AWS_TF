because this is a new cmd window, so the PATH settings are gone. Set them again (Terraform's terraform.exe is in C:\terraform):

cmd
set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
terraform -version

It should show Terraform v1.17.2. Then continue in the same window:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform init -backend-config=backend-aep.hcl -reconfigure

If terraform -version still isn't recognised, check where terraform.exe is:

cmd
dir C:\terraform\terraform.exe

If it's not there, it may be in the extracted folder; then use set PATH=%PATH%;C:\terraform\terraform_1.17.2_windows_amd64 instead.

To avoid this every time: create C:\terraform\env.cmd in Notepad with:

cmd
set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev

Then, in every new window, just type C:\terraform\env.cmd, and you're ready in the right folder.
