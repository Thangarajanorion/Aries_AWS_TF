Saved the plan to: aep.tfplan

To perform exactly these actions, run the following command to apply:
    terraform apply "aep.tfplan"

C:\terraform\aries-terraform-aep\aries-terraform-aep\environments\dev>terraform show -no-color aep.tfplan > plan.txt

C:\terraform\aries-terraform-aep\aries-terraform-aep\environments\dev>findstr /c:"will be destroyed" /c:"must be replaced" plan.txt
  # module.rds.aws_db_instance.this will be destroyed
  # module.rds.aws_db_subnet_group.this will be destroyed
  # module.rds.aws_security_group.db will be destroyed
  # module.rds.aws_vpc_security_group_ingress_rule.postgres["ecs_backend"] will be destroyed
  # module.rds.aws_vpc_security_group_ingress_rule.postgres["ecs_frontend"] will be destroyed

C:\terraform\aries-terraform-aep\aries-terraform-aep\environments\dev>findstr /c:"aws_ecs_service" /c:"aws_ecs_cluster" /c:"aws_route53_record" plan.txt
  # aws_route53_record.app will be created
  + resource "aws_route53_record" "app" {
  # module.ecs.aws_ecs_cluster.this will be created
  + resource "aws_ecs_cluster" "this" {
  # module.ecs.aws_ecs_service.backend will be created
  + resource "aws_ecs_service" "backend" {
  # module.ecs.aws_ecs_service.frontend will be created
  + resource "aws_ecs_service" "frontend" {

C:\terraform\aries-terraform-aep\aries-terraform-aep\environments\dev>findstr /c:"aws_opensearchserverless" /c:"aws_bedrockagent_agent" /c:"aws_bedrockagent_knowledge_base" /c:"aws_bedrock_guardrail" /c:"aws_bedrockagentcore_gateway" plan.txt
  # module.agentcore_gateway.aws_bedrockagentcore_gateway.this will be created
  + resource "aws_bedrockagentcore_gateway" "this" {
  # module.agentcore_gateway.aws_bedrockagentcore_gateway_target.lambda["incident-tools"] will be created
  + resource "aws_bedrockagentcore_gateway_target" "lambda" {
  # module.bedrock.aws_bedrock_guardrail.this will be created
  + resource "aws_bedrock_guardrail" "this" {
  # module.bedrock.aws_bedrock_guardrail_version.this will be created
  + resource "aws_bedrock_guardrail_version" "this" {
  # module.bedrock.aws_bedrockagent_agent.this will be created
  + resource "aws_bedrockagent_agent" "this" {
  # module.bedrock.aws_bedrockagent_agent_alias.this will be created
  + resource "aws_bedrockagent_agent_alias" "this" {
  # module.opensearch.aws_opensearchserverless_access_policy.data will be created
  + resource "aws_opensearchserverless_access_policy" "data" {
  # module.opensearch.aws_opensearchserverless_collection.kb will be created
  + resource "aws_opensearchserverless_collection" "kb" {
  # module.opensearch.aws_opensearchserverless_security_policy.encryption will be created
  + resource "aws_opensearchserverless_security_policy" "encryption" {
  # module.opensearch.aws_opensearchserverless_security_policy.network will be created
  + resource "aws_opensearchserverless_security_policy" "network" {
  # module.opensearch.aws_opensearchserverless_vpc_endpoint.this will be created
  + resource "aws_opensearchserverless_vpc_endpoint" "this" {
  # module.retention.aws_opensearchserverless_access_policy.retention will be created
  + resource "aws_opensearchserverless_access_policy" "retention" {

C:\terraform\aries-terraform-a
