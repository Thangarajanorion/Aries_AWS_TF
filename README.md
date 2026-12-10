kend role have Bedrock permissions today?):

cmd
aws iam list-attached-role-policies --role-name aep-demo-aries-ecs-backend-task-role --query "AttachedPolicies[].PolicyName" --output text
cmd
aws iam list-role-policies --role-name aep-demo-aries-ecs-backend-task-role --output text

If nothing Bedrock-related shows up, the audit is right and we go ahead.

2. Check the permissions boundary allows Bedrock. If it doesn't, adding the policy is pointless:

cmd
aws iam get-policy --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --query "Policy.DefaultVersionId" --output text
cmd
aws iam get-policy-version --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --version-id <version-from-above> --query "PolicyVersion.Document" --output json | findstr /i "bedrock agentcore Deny"

If you get AccessDenied, ask Guru: "Does AEPCloudBoundary allow bedrock:* and bedrock-agentcore:*?"

3. Which Claude model ID does ARIES use?

cmd
findstr /n /i "BEDROCK MODEL anthropic sonnet" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf

4. What's already in the IAM module (role name and existing data sources, to avoid duplicates):

cmd
findstr /n /i "ecs_backend_task_role aws_caller_identity aws_region" C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf

5. Check KB, guardrail and gateway are passed to the IAM module:

cmd
findstr /n /i "knowledge_base guardrail agentcore" C:\terraform\aries-terraform-aep-pgsql\modules\iam\variables.tf C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf

Note: the audit mentions the path client/aep/modules/iam/main.tf, which looks like the ADO repo, while you deploy from C:\terraform\aries-terraform-aep-pgsql. Make sure both are the same code. If they differ, change the one you actually deploy from, then sync ADO.

Send me the outputs, and I'll give you the exact final code for your files.

. Set the path and profile again in this window:

cmd
set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
aws configure list-profiles

Pick your AEP profile from the list, then:

cmd
set AWS_PROFILE=<your-aep-profile>

2. If the session expired, sign in again:

cmd
aws sso login

(Add --use-device-code if the browser doesn't open, like before.)

3. Check it works:

cmd
aws sts get-caller-identity --query Arn --output text

Expected: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_.../s409387@corp.aepsc.com

4. Then rerun check 1:

cmd
aws iam list-attached-role-policies --role-name aep-demo-aries-ecs-backend-task-role --query "AttachedPolicies[].PolicyName" --output text
cmd
aws iam list-role-policies --role-name aep-demo-aries-ecs-backend-task-role --output text

If step 3 works but these give AccessDenied, your
