cd C:\terraform\aries-terraform-aep-pgsql\modules
C:\terraform\aries-terraform-aep-pgsql>cd C:\terraform\aries-terraform-aep-pgsql\modules

C:\terraform\aries-terraform-aep-pgsql\modules>findstr /s /n /i "InvokeClaude claude-sonnet" *.tf
bedrock\variables.tf:115:  default     = "us.anthropic.claude-sonnet-4-6"
iam\backend_bedrock.tf:13:  # "us.anthropic.claude-sonnet-4-6" -> "anthropic.claude-sonnet-4-6"
iam\bedrock_agent_role.tf:47:          "arn:aws:bedrock:${var.aws_region}::foundation-model/anthropic.claude-sonnet-4-6",
iam\bedrock_agent_role.tf:48:          "arn:aws:bedrock:*::foundation-model/anthropic.claude-sonnet-4-6"
iam\variables.tf:28:  description = "Cross-region inference profile the Bedrock Agent uses, e.g. us.anthropic.claude-sonnet-4-6"

C:\terraform\aries-terraform-aep-pgsql\modules>
