Plan: 0 to add, 1 to change, 0 to destroy.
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

Saved the plan to: cw2.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "cw2.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color cw2.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
  # module.iam.aws_iam_role_policy.backend_cloudwatch_read will be updated in-place
Plan: 0 to add, 1 to change, 0 to destroy.

C:\terraform\aries-terraform-aep-pgsql\environmen
