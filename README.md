C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"will be created" /c:"will be updated" /c:"must be replaced" plan.txt
  # aws_route53_record.app is tainted, so must be replaced
  # module.ecs.aws_cloudwatch_log_group.backend will be created
  # module.ecs.aws_cloudwatch_log_group.frontend will be created
  # module.ecs.aws_ecs_cluster.this will be created
  # module.ecs.aws_ecs_service.backend will be created
  # module.ecs.aws_ecs_service.frontend will be created
  # module.ecs.aws_ecs_task_definition.backend will be created
  # module.ecs.aws_ecs_task_definition.frontend will be created
  # module.gateway_tools.aws_lambda_function.this will be updated in-place
  # module.gateway_tools.aws_s3_object.tool_schema will be updated in-place
  # module.iam.aws_iam_policy.aoss_access_policy will be updated in-place
  # module.osi_scheduler.aws_cloudwatch_metric_alarm.errors will be updated in-place
  # module.osi_scheduler.aws_lambda_function.this will be updated in-place
  # module.retention.aws_cloudwatch_event_target.retention will be created
  # module.retention.aws_iam_role_policy.retention_s3[0] will be created
  # module.retention.aws_iam_role_policy_attachment.retention_vpc will be created
  # module.retention.aws_lambda_function.retention will be created
  # module.retention.aws_lambda_permission.allow_events will be created
  # module.s3.aws_s3_bucket.incidents will be updated in-place
  # module.s3.aws_s3_bucket.knowledge will be updated in-place

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
