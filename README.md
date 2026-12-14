aws bedrock list-inference-profiles --region us-east-2 --query "inferenceProfileSummaries[?contains(inferenceProfileId,'gpt-5.6')].[inferenceProfileId,status]" --output table



cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "InvokeClaude claude-sonnet-4-6" modules\iam\*.tf


      {
        Sid    = "InvokeOpenAIGPT56"
        Effect = "Allow"
        Action = ["bedrock:InvokeModel", "bedrock:InvokeModelWithResponseStream"]
        Resource = [
          "arn:aws:bedrock:${local.region}:${local.acct}:inference-profile/us.openai.gpt-5.6-terra",
          "arn:aws:bedrock:${local.region}:${local.acct}:inference-profile/us.openai.gpt-5.6-luna",
          "arn:aws:bedrock:*::foundation-model/openai.gpt-5.6-terra*",
          "arn:aws:bedrock:*::foundation-model/openai.gpt-5.6-luna*"
        ]
      },


      cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan



aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m --format short --filter-pattern "?Converse ?bedrock ?Bedrock ?AccessDenied ?ValidationException"
