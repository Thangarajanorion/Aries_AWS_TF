
To perform exactly these actions, run the following command to apply:
    terraform apply "ecs.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color ecs.tfplan

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  ~ update in-place

Terraform will perform the following actions:

  # module.ecs.aws_ecs_service.frontend will be updated in-place
  ~ resource "aws_ecs_service" "frontend" {
      ~ health_check_grace_period_seconds  = 0 -> 180
        id                                 = "arn:aws:ecs:us-east-2:387340471575:service/aep-demo-aries-cluster/aep-demo-aries-frontend"
        name                               = "aep-demo-aries-frontend"
        tags                               = {}
        # (18 unchanged attributes hidden)

        # (5 unchanged blocks hidden)
    }

Plan: 0 to add, 1 to change, 0 to destroy.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"
  # module.ecs.aws_ecs_service.frontend will be updated in-place

C:\terraform\aries-terraform-aep-pgsql\environmen
