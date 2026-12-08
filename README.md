kely garbled it). Use the full path instead:

cmd
findstr /n "ENVIRONMENT" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf

Expected: one line only, like:

129:        { name = "ENVIRONMENT", value = "Developement" },

(The line number moves up by one after you delete line 118.)

If you still see two lines, the deletion wasn't saved. Open the file again, delete the production line, and save.

Once only one line shows, run the plan:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"

Expected: onl
