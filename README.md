they're in the code.

1. What the two policies allow:

cmd
aws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name aep-demo-aries-backend-bedrock --query PolicyDocument --output json
cmd
aws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name invoke-agentcore-gateway --query PolicyDocument --output json

2. Are they in our Terraform?

cmd
findstr /s /n /i "backend-bedrock invoke-agentcore-gateway aws_iam_role_policy" C:\terraform\aries-terraform-aep-pgsql\modules\*.tf C:\terraform\aries-terraform-aep-pgsql\environments\dev\*.tf

3. The boundary check. Your command failed because <version-from-above> was still in it. Here it is with v119:

cmd
aws iam get-policy-version --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --version-id v119 --query "PolicyVersion.Document" --output json | findstr /i "bedrock agentcore Deny"

What th
