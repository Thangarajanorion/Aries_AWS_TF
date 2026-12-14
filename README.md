Plan: 1 to add, 1 to change, 1 to destroy.
╷
│ Warning: Resource targeting is in effect
│
│ You are creating a plan with the -target option, which means that the result of this plan may not represent all of
│ the changes requested by the current configuration.
│
│ The -target option is not for routine use, and is provided only for exceptional situations such as recovering from
│ errors or mistakes, or when Terraform specifically suggests to use it as part of an error message.
╵

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Saved the plan to: ecs.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "ecs.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created" /c:"FRONTEND_URL" /c:"secret_version"
  # module.ecs.aws_ecs_service.backend will be updated in-place
  # module.ecs.aws_ecs_task_definition.backend must be replaced
                          + name  = "FRONTEND_URL"
