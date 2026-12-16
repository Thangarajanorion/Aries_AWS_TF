########################################
# ECS Backend Task Role - Bedrock access
# The ARIES backend calls Bedrock directly (no Bedrock Agent):
#   - the LLM through cross-region inference profiles
#     (main profile + additional approved profiles, e.g. GPT-5.6 Terra and Luna)
#   - Titan Text Embeddings V2 (query embedding for OpenSearch search)
#   - Retrieve on the knowledge base (plus Get/List for the ARIES connection test)
#   - the guardrail
# The knowledge base and guardrail may be created outside Terraform, so they
# are scoped to this account and region rather than to one ID.
# InvokeGateway is granted by modules/agentcore_gateway (caller_invoke).
########################################

locals {
  # "us.anthropic.claude-sonnet-4-6" -> "anthropic.claude-sonnet-4-6"
  inference_profile_model_id = regex("^[a-z]+\\.(.+)$", var.bedrock_inference_profile_id)[0]

  # Main profile plus the extra approved ones (GPT-5.6 Terra and Luna)
  all_inference_profile_ids = distinct(concat([var.bedrock_inference_profile_id], var.additional_inference_profile_ids))

  invoke_model_resources = flatten([
    for p in local.all_inference_profile_ids : [
      "arn:aws:bedrock:${var.aws_region}:${var.aws_account_id}:inference-profile/${p}",
      # The profile routes to the model in several regions
      "arn:aws:bedrock:*::foundation-model/${regex("^[a-z]+\\.(.+)$", p)[0]}*"
    ]
  ])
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
        Resource = local.invoke_model_resources
      },
      {
        # Titan Text Embeddings V2 (approved by AEP): ARIES embeds search
        # queries itself (client-side query embedding for OpenSearch Serverless)
        Sid      = "TitanEmbeddings"
        Effect   = "Allow"
        Action   = ["bedrock:InvokeModel"]
        Resource = "arn:aws:bedrock:${var.aws_region}::foundation-model/amazon.titan-embed-text-v2:0"
      },
      {
        Sid      = "KnowledgeBaseRetrieve"
        Effect   = "Allow"
        Action   = ["bedrock:Retrieve", "bedrock:GetKnowledgeBase"]
        Resource = "arn:aws:bedrock:${var.aws_region}:${var.aws_account_id}:knowledge-base/*"
      },
      {
        # ARIES lists knowledge bases for the picker and the connection test
        Sid      = "KnowledgeBaseList"
        Effect   = "Allow"
        Action   = ["bedrock:ListKnowledgeBases"]
        Resource = "*"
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
