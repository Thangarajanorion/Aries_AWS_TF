C:\terraform\aries-terraform-aep-pgsql\environments\dev>ws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name aep-demo-aries-backend-bedrock --query PolicyDocument --output json
'ws' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name aep-demo-aries-backend-bedrock --query PolicyDocument --output json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Action": [
                "bedrock:InvokeModel",
                "bedrock:InvokeModelWithResponseStream",
                "bedrock:GetInferenceProfile"
            ],
            "Effect": "Allow",
            "Resource": [
                "arn:aws:bedrock:us-east-2:387340471575:inference-profile/us.anthropic.claude-sonnet-4-6",
                "arn:aws:bedrock:*::foundation-model/anthropic.claude-sonnet-4-6"
            ],
            "Sid": "InvokeModelThroughInferenceProfile"
        },
        {
            "Action": [
                "bedrock:Retrieve"
            ],
            "Effect": "Allow",
            "Resource": "arn:aws:bedrock:us-east-2:387340471575:knowledge-base/*",
            "Sid": "KnowledgeBaseRetrieve"
        },
        {
            "Action": [
                "bedrock:ApplyGuardrail",
                "bedrock:GetGuardrail"
            ],
            "Effect": "Allow",
            "Resource": "arn:aws:bedrock:us-east-2:387340471575:guardrail/*",
            "Sid": "Guardrail"
        }
    ]
}


C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev> aws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name invoke-agentcore-gateway --query PolicyDocument --output json
{
    "Version": "2012-10-17",
    "Statement": [
        {
            "Action": "bedrock-agentcore:InvokeGateway",
            "Effect": "Allow",
            "Resource": "arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/aep-demo-aries-gateway-huy6rdqygn"
        }
    ]
}


C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /s /n /i "backend-bedrock invoke-agentcore-gateway


C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /s /n /i "backend-bedrock invoke-agentcore-gateway

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

C:\terraform\aries-terraform-aep-pgsql\environments\dev>

C:\terraform\aries-terraform-aep-pgsql\environments\dev> findstr /s /n /i "backend-bedrock invoke-agentcore-gateway aws_iam_role_policy" C:\terraform\aries-terraform-aep-pgsql\modules*.tf C:\terraform\aries-terraform-aep-pgsql\environments\dev*.tf

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam get-policy-version --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --version-id v119 --query "PolicyVersion.Document" --output json | findstr /i "bedrock agentcore Deny"
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Sid": "DenyKMSDisableDelete"
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Sid": "DenyNonApprovedRegions"
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Effect": "Deny",
            "Sid": "DenyMarketplaceAMIAccess"
            "Effect": "Deny",
            "Sid": "DenyConsoleAccountCreation"
            "Effect": "Deny",
            "Sid": "DenySageMakerOutsideVPC"
            "Effect": "Deny",
            "Sid": "DenySecurityHubChanges"
            "Effect": "Deny",
            "Sid": "DenyUsers"
            "Effect": "Deny",
            "Sid": "DenyProtectedTags"

C:\terraform\aries-terraform-aep-pgsql\
