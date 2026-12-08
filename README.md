e change

cmd
cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"

Expected:

module.ecs.aws_ecs_task_definition.backend and .frontend must be replaced (normal: a new revision)
module.ecs.aws_ecs_service.backend and .frontend will be updated
Possibly the 2 S3 bucket tag updates from before
Nothing else, and no "will be destroyed" for anything outside the task definitions

If it matches, apply:

cmd
terraform apply ecs.tfplan

In parallel,
