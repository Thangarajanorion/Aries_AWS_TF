Plan: 22 to add, 45 to change, 0 to destroy.

Changes to Outputs:
  + agentcore_gateway_url        = "https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp"
  + app_fqdn                     = (known after apply)
  + bedrock_guardrail_id         = "xbfqacxps4mk"
  + bedrock_guardrail_version    = "1"
  ~ bedrock_kb_id                = "" -> "JPAYT4GPBD"
  + bedrock_kb_role_arn          = "arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role"
  + ecs_backend_task_role_arn    = "arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role"
  + incident_tools_lambda_arn    = "arn:aws:lambda:us-east-2:387340471575:function:aep-demo-aries-incident-tools"
  + incident_tools_schema_s3_uri = "s3://aep-demo-aries-incidents-bucket/gateway-tools/incident-tools.json"
  + opensearch_endpoint          = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
  + retention_lambda_role_arn    = (known after apply)

───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────

Saved the plan to: aep.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "aep.tfplan"

C:\terraform\aries-terraform-aep-pgsql\environments\dev>terraform show -no-color aep.tfplan > plan.txt

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"will be destroyed" /c:"must be replaced" plan.txt

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"aws_opensearchserverless" /c:"aws_bedrockagent_agent" /c:"aws_bedrock_guardrail" /c:"aws_bedrockagentcore_gateway" plan.txt

C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /c:"aws_ecs_service" /c:"aws_ecs_cluster" /c:"aws_route53_record" plan.txt
  # aws_route53_record.app will be created
  + resource "aws_route53_record" "app" {
  # module.ecs.aws_ecs_cluster.this will be created
  + resource "aws_ecs_cluster" "this" {
  # module.ecs.aws_ecs_service.backend will be created
  + resource "aws_ecs_service" "backend" {
  # module.ecs.aws_ecs_service.frontend will be created
  + resource "aws_ecs_service" "frontend" {

C:\terraform\aries-terraform-aep-pgsql
