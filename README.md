 Warning: Resource targeting is in effect
│
│ You are creating a plan with the -target option, which means that the result of this plan may not represent all of
│ the changes requested by the current configuration.
│
│ The -target option is not for routine use, and is provided only for exceptional situations such as recovering from
│ errors or mistakes, or when Terraform specifically suggests to use it as part of an error message.
╵

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Saved the plan to: osi.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "osi.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color osi.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
  # aws_cloudwatch_log_group.osi will be created
  # aws_iam_role.kb_embed_lambda will be created
  # aws_iam_role.osi_pipeline will be created
  # aws_iam_role_policy.kb_embed_titan will be created
  # aws_iam_role_policy.osi_pipeline will be created
  # aws_iam_role_policy_attachment.kb_embed_basic will be created
  # aws_lambda_function.kb_embed will be created
  # aws_osis_pipeline.incidents will be created
  # aws_osis_pipeline.knowledge will be created
  # aws_security_group.osi_pipeline will be created
Plan: 10 to add, 0 to change, 0 to destroy.

C:\terraform\aries-terraform-aep-pgsql\enviro
