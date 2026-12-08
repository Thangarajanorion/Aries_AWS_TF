
C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"
  # module.ecs.aws_ecs_service.backend will be updated in-place
  # module.ecs.aws_ecs_service.frontend will be updated in-place
  # module.ecs.aws_ecs_task_definition.backend must be replaced

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
