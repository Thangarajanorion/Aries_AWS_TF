odule.osi_scheduler.aws_iam_role_policy.scheduler: Creation complete after 0s [id=aep-demo-aries-osi-scheduler-invoke:invoke-osi-scheduler]
module.osi_scheduler.aws_cloudwatch_metric_alarm.errors: Creation complete after 0s [id=aep-demo-aries-osi-scheduler-errors]
╷
│ Error: creating Bedrock AgentCore Gateway
│
│   with module.agentcore_gateway.aws_bedrockagentcore_gateway.this,
│   on ..\..\modules\agentcore_gateway\main.tf line 102, in resource "aws_bedrockagentcore_gateway" "this":
│  102: resource "aws_bedrockagentcore_gateway" "this" {
│
│ ID: "aep-demo-aries-gateway"
│ Cause: operation error Bedrock AgentCore Control: CreateGateway, , AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ bedrock-agentcore:CreateGateway on resource: arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/* because no identity-based policy allows the
│ bedrock-agentcore:CreateGateway action"
│
╵
╷
│ Error: creating OpenSearch Serverless Security Policy
│
│   with module.opensearch.aws_opensearchserverless_security_policy.encryption,
│   on ..\..\modules\opensearch\main.tf line 24, in resource "aws_opensearchserverless_security_policy" "encryption":
│   24: resource "aws_opensearchserverless_security_policy" "encryption" {
│
│ ID: aep-demo-aries-enc
│ Cause: operation error OpenSearchServerless: CreateSecurityPolicy, , api error AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ aoss:CreateSecurityPolicy on resource: aoss:collection/aep-demo-aries-kb because no identity-based policy allows the aoss:CreateSecurityPolicy action"
│
╵
╷
│ Error: creating OpenSearch Serverless Access Policy
│
│   with module.opensearch.aws_opensearchserverless_access_policy.data,
│   on ..\..\modules\opensearch\main.tf line 72, in resource "aws_opensearchserverless_access_policy" "data":
│   72: resource "aws_opensearchserverless_access_policy" "data" {
│
│ ID: aep-demo-aries-data
│ Cause: operation error OpenSearchServerless: CreateAccessPolicy, , api error AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ aoss:CreateAccessPolicy on resource: aoss:collection/aep-demo-aries-kb because no identity-based policy allows the aoss:CreateAccessPolicy action"
│
╵
╷
│ Error: creating OpenSearch Serverless VPC Endpoint
│
│   with module.opensearch.aws_opensearchserverless_vpc_endpoint.this,
│   on ..\..\modules\opensearch\main.tf line 137, in resource "aws_opensearchserverless_vpc_endpoint" "this":
│  137: resource "aws_opensearchserverless_vpc_endpoint" "this" {
│
│ ID: aep-demo-aries-aoss-vpce
│ Cause: operation error OpenSearchServerless: CreateVpcEndpoint, , api error AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ aoss:CreateVpcEndpoint because no identity-based policy allows the aoss:CreateVpcEndpoint action"
│
╵
╷
│ Error: creating S3 Bucket (aep-demo-aries-knowledge-bucket) Public Access Block: operation error S3: PutPublicAccessBlock, https response error StatusCode: 403, RequestID: 4JQFE9ZYC91JA5NJ, HostID: eEFd0UBd8BFy9ff7tL0DXPHJlM5dKldJt1YHpio8wvaA6Zjj1jDqkC3boI0/FWoGL1b0akH4qXBPLGWaUNriuBvRlvCLYVeN, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: s3:PutBucketPublicAccessBlock on resource: "arn:aws:s3:::aep-demo-aries-knowledge-bucket" with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-fwm6jhgn
│
│   with module.s3.aws_s3_bucket_public_access_block.knowledge_block,
│   on ..\..\modules\s3\main.tf line 42, in resource "aws_s3_bucket_public_access_block" "knowledge_block":
│   42: resource "aws_s3_bucket_public_access_block" "knowledge_block" {
│
╵
╷
│ Error: creating S3 Bucket (aep-demo-aries-incidents-bucket) Public Access Block: operation error S3: PutPublicAccessBlock, https response error StatusCode: 403, RequestID: 4JQ5CBR3KDA23Z5J, HostID: 6Q4imbOhkNaBAO1zlbZF6yzIVtBnYf/Hrva/NhrgKYmz6/yfOMGgtXfvTnoLveuGrW8D2rkLwPJF1AskbmTyaBqyQZjDDqBR, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: s3:PutBucketPublicAccessBlock on resource: "arn:aws:s3:::aep-demo-aries-incidents-bucket" with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-fwm6jhgn
│
│   with module.s3.aws_s3_bucket_public_access_block.incidents_block,
│   on ..\..\modules\s3\main.tf line 51, in resource "aws_s3_bucket_public_access_block" "incidents_block":
│   51: resource "aws_s3_bucket_public_access_block" "incidents_block" {
│
╵

C:\terraform\aries-terraform-aep-pgsql\environment
