C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws sts get-caller-identity --query Arn --output text
arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam list-attached-role-policies --role-name aep-demo-aries-ecs-backend-task-role --query "AttachedPolicies[].PolicyName" --output text
aep-demo-aries-aoss-access-policy       aep-demo-aries-opensearch-policy        aep-demo-aries-s3-access-policy


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam list-role-policies --role-name aep-demo-aries-ecs-backend-task-role --output text
POLICYNAMES     aep-demo-aries-backend-bedrock
POLICYNAMES     invoke-agentcore-gateway


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam list-role-policies --role-name aep-demo-aries-ecs-backend-task-role --output text
POLICYNAMES     aep-demo-aries-backend-bedrock
POLICYNAMES     invoke-agentcore-gateway


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam get-policy --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --query "Policy.DefaultVersionId" --output text
v119


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws iam get-policy-version --policy-arn arn:aws:iam::387340471575:policy/AEPCloudBoundary --version-id <version-from-above> --query "PolicyVersion.Document" --output json | findstr /i "bedrock agentcore Deny"
The system cannot find the file specified.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "BEDROCK MODEL anthropic sonnet" C:\terraform\aries-terraform-aep-pgsql\modules\ecs\main.tf
54:  # passed (e.g. no BEDROCK_AGENT_ID when the Bedrock Agent is not created).
57:      BEDROCK_AGENT_ID          = var.bedrock_agent_id
58:      BEDROCK_AGENT_ALIAS_ID    = var.bedrock_agent_alias_id
59:      BEDROCK_KNOWLEDGE_BASE_ID = var.bedrock_knowledge_base_id
60:      BEDROCK_GUARDRAIL_ID      = var.bedrock_guardrail_id
61:      BEDROCK_GUARDRAIL_VERSION = var.bedrock_guardrail_version

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "ecs_backend_task_role aws_caller_identity aws_region" C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf
43:resource "aws_iam_role" "ecs_backend_task_role" {
119:  role       = aws_iam_role.ecs_backend_task_role.name
150:  role       = aws_iam_role.ecs_backend_task_role.name
169:      Resource = coalesce(var.opensearch_collection_arn, "arn:aws:aoss:${var.aws_region}:${var.aws_account_id}:collection/*")
179:  role       = aws_iam_role.ecs_backend_task_role.name

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /n /i "knowledge_base guardrail agentcore" C:\terraform\aries-terraform-aep-pgsql\modules\iam\variables.tf C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:65:  knowledge_base_id     = var.create_bedrock_kb ? module.bedrock.knowledge_base_id : var.existing_knowledge_base_id
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:66:  agentcore_gateway_url = module.agentcore_gateway.gateway_url
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:298:  bedrock_knowledge_base_id = local.knowledge_base_id
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:299:  bedrock_guardrail_id      = module.bedrock.guardrail_id
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:300:  bedrock_guardrail_version = module.bedrock.guardrail_version
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:301:  agentcore_gateway_url     = local.agentcore_gateway_url
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:333:  create_knowledge_base = var.create_bedrock_kb && var.create_knowledge_base
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:335:  create_guardrail           = var.create_guardrail
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:336:  existing_guardrail_id      = var.existing_guardrail_id
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:337:  existing_guardrail_version = var.existing_guardrail_version
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:445:# LEVEL 7 - AgentCore Gateway (MCP tools for the ARIES agents)
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:447:module "agentcore_gateway" {
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:448:  source = "../../modules/agentcore_gateway"
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:458:  create_gateway       = var.create_agentcore_gateway
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:459:  existing_gateway_arn = var.existing_agentcore_gateway_arn
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:460:  existing_gateway_url = var.existing_agentcore_gateway_url
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:462:  authorizer_type       = var.agentcore_gateway_authorizer_type
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:464:  jwt_allowed_audiences = var.agentcore_gateway_jwt_allowed_audiences
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:465:  jwt_allowed_clients   = var.agentcore_gateway_jwt_allowed_clients
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:468:  lambda_targets = merge(var.agentcore_gateway_lambda_targets, {
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:475:  openapi_targets    = var.agentcore_gateway_openapi_targets
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:476:  mcp_server_targets = var.agentcore_gateway_mcp_server_targets
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:478:  # The bedrock-agentcore.gateway endpoint is created with the other VPC
C:\terraform\aries-terraform-aep-pgsql\environments\dev\main.tf:485:  kms_key_arn = var.agentcore_gateway_kms_key_arn

C:\terraform\aries-terraform-aep-pgsql\environme
