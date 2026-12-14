cd C:\terraform\aries-terraform-aep-pgsql\modules\iam
copy backend_bedrock.tf backend_bedrock.tf.bak
copy /Y "%USERPROFILE%\Downloads\backend_bedrock.tf" backend_bedrock.tf


notepad variables.tf


variable "additional_inference_profile_ids" {
  description = "Extra Bedrock inference profiles the backend may call (approved by AEP)"
  type        = list(string)
  default     = ["us.openai.gpt-5.6-terra", "us.openai.gpt-5.6-luna"]
}



cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"inference-profile" /c:"foundation-model" /c:"Plan:"
an: 0 to add, 1 to change, 0 to destroy.
╷
│ Warning: Resource targeting is in effect
│
│ You are creating a plan with the -target option, which means that the result of this plan may not represent all of the changes requested by the current
│ configuration.
│
│ The -target option is not for routine use, and is provided only for exceptional situations such as recovering from errors or mistakes, or when Terraform
│ specifically suggests to use it as part of an error message.
╵

──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Saved the plan to: iam.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "iam.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"inference-profile" /c:"foundation-model" /c:"Plan:"
  # module.iam.aws_iam_role_policy.backend_bedrock will be updated in-place
                            "arn:aws:bedrock:us-east-2:387340471575:inference-profile/us.anthropic.claude-sonnet-4-6",
                          - "arn:aws:bedrock:*::foundation-model/anthropic.claude-sonnet-4-6",
                          + "arn:aws:bedrock:*::foundation-model/anthropic.claude-sonnet-4-6*",
                          + "arn:aws:bedrock:us-east-2:387340471575:inference-profile/us.openai.gpt-5.6-terra",
                          + "arn:aws:bedrock:*::foundation-model/openai.gpt-5.6-terra*",
                          + "arn:aws:bedrock:us-east-2:387340471575:inference-profile/us.openai.gpt-5.6-luna",
                          + "arn:aws:bedrock:*::foundation-model/openai.gpt-5.6-luna*",
Plan: 0 to add, 1 to change, 0 to destroy.
