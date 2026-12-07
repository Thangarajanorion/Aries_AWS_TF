To perform exactly these actions, run the following command to apply:
    terraform apply "ecs.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color ecs.tfplan | findstr /c:"will be created" /c:"will be updated" /c:"must be replaced" /c:"will be destroyed"
  # module.ecs.aws_cloudwatch_log_group.backend will be created
  # module.ecs.aws_cloudwatch_log_group.frontend will be created
  # module.ecs.aws_ecs_cluster.this will be created
  # module.ecs.aws_ecs_service.backend will be created
  # module.ecs.aws_ecs_service.frontend will be created
  # module.ecs.aws_ecs_task_definition.backend will be created
  # module.ecs.aws_ecs_task_definition.frontend will be created
  # module.s3.aws_s3_bucket.incidents will be updated in-place
  # module.s3.aws_s3_bucket.knowledge will be updated in-place

C:\terraform\aries-terraform-aep-pgsql\environm
