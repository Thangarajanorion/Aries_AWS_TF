C:\terraform\aries-terraform-aep-pgsql\modules\iam>findstr /n /i "bucket" variables.tf

C:\terraform\aries-terraform-aep-pgsql\modules\iam>cd ..\..\environments\dev

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "bucket" main.tf aep.tfvars
main.tf:119:  manage_bucket_public_access_block = var.manage_bucket_public_access_block
main.tf:328:  kb_s3_bucket_arn             = module.s3.knowledge_bucket_arn
main.tf:398:  incidents_bucket_arn = module.s3.incidents_bucket_arn
main.tf:431:      bucket           = module.s3.incidents_bucket_name
main.tf:437:      bucket           = module.s3.knowledge_bucket_name
main.tf:498:  incidents_bucket_name = module.s3.incidents_bucket_name
main.tf:499:  incidents_bucket_arn  = module.s3.incidents_bucket_arn
aep.tfvars:73:# S3 public access is blocked at the account level; bucket-level changes are denied (SCP p-fwm6jhgn)
aep.tfvars:74:manage_bucket_public_access_block = false
aep.tfvars:101:# Bedrock knowledge base aep-demo-aries-kb (data source HCF1MPRFOX, bucket aep-demo-aries-knowledge-bucket)

C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql\modules\iam

C:\terraform\aries-terraform-aep-pgsql\modules\iam>copy main.tf main.tf.bak
        1 file(s) copied.

C:\terraform\aries-terraform-aep-pgsql\modules\iam>copy /Y "%USERPROFILE%\Downloads\main.tf" main.tf
        1 file(s) copied.

C:\terraform\aries-terraform-aep-pgsql\modules\iam>copy /Y "%USERPROFILE%\Downloads\backend_s3.tf" backend_s3.tf
The system cannot find the file specified.

C:\terraform\aries-terraform-aep-pgsql\modules\iam>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n "backend_s3_attach frontend_s3_attach" *.tf

C:\terraform\aries-terraform-aep-pgsql>cd environments\dev

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform validate
Success! The configuration is valid.


C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
module.iam.aws_iam_policy.s3_access_policy: Refreshing state... [id=arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy]
module.iam.aws_iam_role_policy_attachment.backend_s3_attach: Refreshing state... [id=aep-demo-aries-ecs-backend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy]
module.iam.aws_iam_role_policy_attachment.frontend_s3_attach: Refreshing state... [id=aep-demo-aries-ecs-frontend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy]
module.iam.aws_iam_role.bedrock_agent_role: Refreshing state... [id=aep-demo-aries-bedrock-agent-role]
module.iam.aws_iam_policy.opensearch_access_policy: Refreshing state... [id=arn:aws:iam::387340471575:policy/aep-demo-aries-opensearch-policy]
module.iam.aws_iam_policy.aoss_access_policy: Refreshing state... [id=arn:aws:iam::387340471575:policy/aep-demo-aries-aoss-access-policy]
module.iam.aws_iam_role.ecs_execution_role: Refreshing state... [id=aep-demo-aries-ecs-execution-role]
module.iam.aws_iam_role.ecs_frontend_task_role: Refreshing state... [id=aep-demo-aries-ecs-frontend-task-role]
module.iam.aws_iam_role.bedrock_kb_role: Refreshing state... [id=aep-demo-aries-bedrock-kb-role]
module.iam.aws_iam_role.ecs_backend_task_role: Refreshing state... [id=aep-demo-aries-ecs-backend-task-role]
module.secrets.aws_secretsmanager_secret.backend: Refreshing state... [id=arn:aws:secretsmanager:us-east-2:387340471575:secret:aep-demo-aries-backend-secrets-YsKZkD]
module.iam.aws_iam_role_policy_attachment.ecs_execution_policy: Refreshing state... [id=aep-demo-aries-ecs-execution-role/arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy]
module.iam.aws_iam_role_policy.ecs_execution_secrets: Refreshing state... [id=aep-demo-aries-ecs-execution-role:read-backend-secrets]
module.iam.aws_iam_role_policy_attachment.backend_aoss_attach: Refreshing state... [id=aep-demo-aries-ecs-backend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-aoss-access-policy]
module.iam.aws_iam_role_policy_attachment.backend_opensearch_attach: Refreshing state... [id=aep-demo-aries-ecs-backend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-opensearch-policy]
module.iam.aws_iam_role_policy.backend_bedrock: Refreshing state... [id=aep-demo-aries-ecs-backend-task-role:aep-demo-aries-backend-bedrock]
module.iam.aws_iam_role_policy.bedrock_agent_policy: Refreshing state... [id=aep-demo-aries-bedrock-agent-role:aep-demo-aries-bedrock-agent-policy]
module.iam.aws_iam_role_policy.bedrock_kb_embedding_policy: Refreshing state... [id=aep-demo-aries-bedrock-kb-role:aep-demo-aries-bedrock-kb-embed-policy]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following symbols:
  - destroy

Terraform will perform the following actions:

  # module.iam.aws_iam_role_policy_attachment.backend_s3_attach will be destroyed
  # (because aws_iam_role_policy_attachment.backend_s3_attach is not in configuration)
  - resource "aws_iam_role_policy_attachment" "backend_s3_attach" {
      - id         = "aep-demo-aries-ecs-backend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy" -> null
      - policy_arn = "arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy" -> null
      - role       = "aep-demo-aries-ecs-backend-task-role" -> null
    }

  # module.iam.aws_iam_role_policy_attachment.frontend_s3_attach will be destroyed
  # (because aws_iam_role_policy_attachment.frontend_s3_attach is not in configuration)
  - resource "aws_iam_role_policy_attachment" "frontend_s3_attach" {
      - id         = "aep-demo-aries-ecs-frontend-task-role/arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy" -> null
      - policy_arn = "arn:aws:iam::387340471575:policy/aep-demo-aries-s3-access-policy" -> null
      - role       = "aep-demo-aries-ecs-frontend-task-role" -> null
    }

Plan: 0 to add, 0 to change, 2 to destroy.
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

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"Plan:"
  # module.iam.aws_iam_role_policy_attachment.backend_s3_attach will be destroyed
  # module.iam.aws_iam_role_policy_attachment.frontend_s3_attach will be destroyed
Plan: 0 to add, 0 to change, 2 to destroy.

C:\terraform\aries-terraform-aep-pgsql\envir
