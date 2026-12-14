C:\terraform\aries-terraform-aep-pgsql\modules>type iam\backend_bedrock.tf
########################################
# ECS Backend Task Role - Bedrock access
# The ARIES backend calls Bedrock directly (no Bedrock Agent):
#   - the Claude model through the cross-region inference profile
#   - Retrieve on the knowledge base
#   - the guardrail
# The knowledge base and guardrail may be created outside Terraform, so they
# are scoped to this account and region rather than to one ID.
# InvokeGateway is granted by modules/agentcore_gateway (caller_invoke).
########################################

locals {
  # "us.anthropic.claude-sonnet-4-6" -> "anthropic.claude-sonnet-4-6"
  inference_profile_model_id = regex("^[a-z]+\\.(.+)$", var.bedrock_inference_profile_id)[0]
}

resource "aws_iam_role_policy" "backend_bedrock" {
  name = "${var.name_prefix}-backend-bedrock"
  role = aws_iam_role.ecs_backend_task_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "InvokeModelThroughInferenceProfile"
        Effect = "Allow"
        Action = [
          "bedrock:InvokeModel",
          "bedrock:InvokeModelWithResponseStream",
          "bedrock:GetInferenceProfile"
        ]
        Resource = [
          "arn:aws:bedrock:${var.aws_region}:${var.aws_account_id}:inference-profile/${var.bedrock_inference_profile_id}",
          # The profile routes to the model in several regions
          "arn:aws:bedrock:*::foundation-model/${local.inference_profile_model_id}"
        ]
      },
      {
        Sid      = "KnowledgeBaseRetrieve"
        Effect   = "Allow"
        Action   = ["bedrock:Retrieve"]
        Resource = "arn:aws:bedrock:${var.aws_region}:${var.aws_account_id}:knowledge-base/*"
      },
      {
        Sid      = "Guardrail"
        Effect   = "Allow"
        Action   = ["bedrock:ApplyGuardrail", "bedrock:GetGuardrail"]
        Resource = "arn:aws:bedrock:${var.aws_region}:${var.aws_account_id}:guardrail/*"
      }
    ]
  })
}

C:\terraform\aries-terraform-aep-pgsql\m
