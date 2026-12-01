│ Error: creating IAM Role (aep-demo-aries-agentcore-gateway-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 762d20e0-29c5-4d8d-a738-3cfed67041af, api error ValidationError: 2 validation errors detected: Value at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.8.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.agentcore_gateway.aws_iam_role.gateway,
│   on ..\..\modules\agentcore_gateway\main.tf line 26, in resource "aws_iam_role" "gateway":
│   26: resource "aws_iam_role" "gateway" {
│
╵
╷
│ Error: creating CloudWatch Logs Log Group (/aws/vendedlogs/bedrock-agentcore/gateway/aep-demo-aries-gateway): operation error CloudWatch Logs: CreateLogGroup, https response error StatusCode: 400, RequestID: 7efcf8e6-48ec-404f-b8dc-e373dd195f72, InvalidParameterException: 1 validation error detected: Value at 'tags' failed to satisfy constraint: Map value must satisfy constraint: [Member must have length less than or equal to 256, Member must have length greater than or equal to 0, Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$]
│
│   with module.agentcore_gateway.aws_cloudwatch_log_group.gateway[0],
│   on ..\..\modules\agentcore_gateway\main.tf line 308, in resource "aws_cloudwatch_log_group" "gateway":
│  308: resource "aws_cloudwatch_log_group" "gateway" {
│
╵
╷
│ Error: creating ELBv2 application Load Balancer (aep-demo-aries-alb): operation error Elastic Load Balancing v2: CreateLoadBalancer, https response error StatusCode: 400, RequestID: 4190bd02-132f-438c-9552-e4342f962dbe, api error ValidationError: 2 validation errors detected: Value '<business unit>' at 'tags.5.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$; Value '<cost center>' at 'tags.7.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$
│
│   with module.alb.aws_lb.this,
│   on ..\..\modules\alb\main.tf line 6, in resource "aws_lb" "this":
│    6: resource "aws_lb" "this" {
│
╵
╷
│ Error: creating ELBv2 Target Group (aep-demo-aries-backend-tg): operation error Elastic Load Balancing v2: CreateTargetGroup, https response error StatusCode: 400, RequestID: fb737476-7115-4122-93a3-e9b7a260b33a, api error ValidationError: 2 validation errors detected: Value '<cost center>' at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$; Value '<business unit>' at 'tags.8.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$
│
│   with module.alb.aws_lb_target_group.backend,
│   on ..\..\modules\alb\main.tf line 20, in resource "aws_lb_target_group" "backend":
│   20: resource "aws_lb_target_group" "backend" {
│
╵
╷
│ Error: creating ELBv2 Target Group (aep-demo-aries-frontend-tg): operation error Elastic Load Balancing v2: CreateTargetGroup, https response error StatusCode: 400, RequestID: 26e2e8d6-a1b4-45e4-9e0a-1a159a7d1c3c, api error ValidationError: 2 validation errors detected: Value '<business unit>' at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$; Value '<cost center>' at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$
│
│   with module.alb.aws_lb_target_group.frontend,
│   on ..\..\modules\alb\main.tf line 40, in resource "aws_lb_target_group" "frontend":
│   40: resource "aws_lb_target_group" "frontend" {
│
╵
╷
│ Error: updating tags for ECR (Elastic Container Registry) Repository (arn:aws:ecr:us-east-2:387340471575:repository/aep-demo-aries-api): operation error ECR: TagResource, https response error StatusCode: 400, RequestID: 739224a4-2d48-4ee9-9a69-174bca24ce30, InvalidTagParameterException: Tag parameters are invalid
│
│   with module.ecr.aws_ecr_repository.backend,
│   on ..\..\modules\ecr\main.tf line 5, in resource "aws_ecr_repository" "backend":
│    5: resource "aws_ecr_repository" "backend" {
│
╵
╷
│ Error: updating tags for ECR (Elastic Container Registry) Repository (arn:aws:ecr:us-east-2:387340471575:repository/aep-demo-aries-fe): operation error ECR: TagResource, https response error StatusCode: 400, RequestID: cb7921d4-a787-4e7c-b79a-3e0ae8469a9f, InvalidTagParameterException: Tag parameters are invalid
│
│   with module.ecr.aws_ecr_repository.frontend,
│   on ..\..\modules\ecr\main.tf line 24, in resource "aws_ecr_repository" "frontend":
│   24: resource "aws_ecr_repository" "frontend" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-incident-tools-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 1bbd48b2-5b36-4ea5-b4fc-020d48448ba2, api error ValidationError: 2 validation errors detected: Value at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.3.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.gateway_tools.aws_iam_role.lambda,
│   on ..\..\modules\gateway_tools\main.tf line 14, in resource "aws_iam_role" "lambda":
│   14: resource "aws_iam_role" "lambda" {
│
╵
╷
│ Error: creating CloudWatch Logs Log Group (/aws/lambda/aep-demo-aries-incident-tools): operation error CloudWatch Logs: CreateLogGroup, https response error StatusCode: 400, RequestID: ce2016be-b45f-481b-9efc-ddc34970fe60, InvalidParameterException: 1 validation error detected: Value at 'tags' failed to satisfy constraint: Map value must satisfy constraint: [Member must have length less than or equal to 256, Member must have length greater than or equal to 0, Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$]
│
│   with module.gateway_tools.aws_cloudwatch_log_group.lambda,
│   on ..\..\modules\gateway_tools\main.tf line 56, in resource "aws_cloudwatch_log_group" "lambda":
│   56: resource "aws_cloudwatch_log_group" "lambda" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-bedrock-agent-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 70d736aa-859e-4aa5-a30f-3c2d0275b801, api error ValidationError: 2 validation errors detected: Value at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.6.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_role.bedrock_agent_role,
│   on ..\..\modules\iam\bedrock_agent_role.tf line 5, in resource "aws_iam_role" "bedrock_agent_role":
│    5: resource "aws_iam_role" "bedrock_agent_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-execution-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 8f20365b-dc2a-4a0d-8e03-b2929ba8631d, api error ValidationError: 2 validation errors detected: Value at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_role.ecs_execution_role,
│   on ..\..\modules\iam\main.tf line 4, in resource "aws_iam_role" "ecs_execution_role":
│    4: resource "aws_iam_role" "ecs_execution_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-backend-task-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: ced26221-cbae-4edc-94d0-64adae6cd0b3, api error ValidationError: 2 validation errors detected: Value at 'tags.1.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.7.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_role.ecs_backend_task_role,
│   on ..\..\modules\iam\main.tf line 42, in resource "aws_iam_role" "ecs_backend_task_role":
│   42: resource "aws_iam_role" "ecs_backend_task_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-frontend-task-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 183ffb71-a02e-44c6-9ddb-59f10198a733, api error ValidationError: 2 validation errors detected: Value at 'tags.6.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.8.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_role.ecs_frontend_task_role,
│   on ..\..\modules\iam\main.tf line 60, in resource "aws_iam_role" "ecs_frontend_task_role":
│   60: resource "aws_iam_role" "ecs_frontend_task_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-bedrock-kb-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: df24e9c8-8ba8-4e6e-bb9a-5006a2c56e77, api error ValidationError: 2 validation errors detected: Value at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.8.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_role.bedrock_kb_role,
│   on ..\..\modules\iam\main.tf line 78, in resource "aws_iam_role" "bedrock_kb_role":
│   78: resource "aws_iam_role" "bedrock_kb_role" {
│
╵
╷
│ Error: creating IAM Policy (aep-demo-aries-s3-access-policy): operation error IAM: CreatePolicy, https response error StatusCode: 400, RequestID: f46c3871-f466-4768-9d63-7e42835d80ae, api error ValidationError: 2 validation errors detected: Value at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_policy.s3_access_policy,
│   on ..\..\modules\iam\main.tf line 96, in resource "aws_iam_policy" "s3_access_policy":
│   96: resource "aws_iam_policy" "s3_access_policy" {
│
╵
╷
│ Error: creating IAM Policy (aep-demo-aries-opensearch-policy): operation error IAM: CreatePolicy, https response error StatusCode: 400, RequestID: 71d4d0c2-dbb6-42e7-8dfa-55538f74f1ea, api error ValidationError: 2 validation errors detected: Value at 'tags.1.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.7.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_policy.opensearch_access_policy,
│   on ..\..\modules\iam\main.tf line 130, in resource "aws_iam_policy" "opensearch_access_policy":
│  130: resource "aws_iam_policy" "opensearch_access_policy" {
│
╵
╷
│ Error: creating IAM Policy (aep-demo-aries-aoss-access-policy): operation error IAM: CreatePolicy, https response error StatusCode: 400, RequestID: 89ebd3ef-37a1-4e64-ae0e-229bad38183c, api error ValidationError: 2 validation errors detected: Value at 'tags.5.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.7.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.iam.aws_iam_policy.aoss_access_policy,
│   on ..\..\modules\iam\main.tf line 154, in resource "aws_iam_policy" "aoss_access_policy":
│  154: resource "aws_iam_policy" "aoss_access_policy" {
│
╵
╷
│ Error: creating IAM OIDC Provider: operation error IAM: CreateOpenIDConnectProvider, https response error StatusCode: 400, RequestID: d8a20ada-39cb-4695-8a71-7ee98730d12f, api error ValidationError: 2 validation errors detected: Value at 'tags.2.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.8.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.identity.aws_iam_openid_connect_provider.this,
│   on ..\..\modules\identity\main.tf line 5, in resource "aws_iam_openid_connect_provider" "this":
│    5: resource "aws_iam_openid_connect_provider" "this" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-identity-role): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: a9ba5037-f4f2-4345-8607-5fcb1552673f, api error ValidationError: 2 validation errors detected: Value at 'tags.1.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.3.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.identity.aws_iam_role.identity_role,
│   on ..\..\modules\identity\main.tf line 18, in resource "aws_iam_role" "identity_role":
│   18: resource "aws_iam_role" "identity_role" {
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
│ Error: creating CloudWatch Logs Log Group (/aws/lambda/aep-demo-aries-osi-scheduler): operation error CloudWatch Logs: CreateLogGroup, https response error StatusCode: 400, RequestID: 1e09c5bd-81a6-4872-8499-599375434a97, InvalidParameterException: 1 validation error detected: Value at 'tags' failed to satisfy constraint: Map value must satisfy constraint: [Member must have length less than or equal to 256, Member must have length greater than or equal to 0, Member must satisfy regular expression pattern: ^([\p{L}\p{Z}\p{N}_.:/=+\-@]*)$]
│
│   with module.osi_scheduler.aws_cloudwatch_log_group.lambda,
│   on ..\..\modules\osi_scheduler\main.tf line 32, in resource "aws_cloudwatch_log_group" "lambda":
│   32: resource "aws_cloudwatch_log_group" "lambda" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-osi-scheduler-lambda): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: 6cb063b0-c7d4-4341-8edc-02f4cbb824c8, api error ValidationError: 2 validation errors detected: Value at 'tags.1.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.7.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.osi_scheduler.aws_iam_role.lambda,
│   on ..\..\modules\osi_scheduler\main.tf line 73, in resource "aws_iam_role" "lambda":
│   73: resource "aws_iam_role" "lambda" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-osi-scheduler-invoke): operation error IAM: CreateRole, https response error StatusCode: 400, RequestID: c67c0622-650e-4bca-8a18-5bcddde7b530, api error ValidationError: 2 validation errors detected: Value at 'tags.4.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*; Value at 'tags.6.member.value' failed to satisfy constraint: Member must satisfy regular expression pattern: [\p{L}\p{Z}\p{N}_.:/=+\-@]*
│
│   with module.osi_scheduler.aws_iam_role.scheduler,
│   on ..\..\modules\osi_scheduler\main.tf line 126, in resource "aws_iam_role" "scheduler":
│  126: resource "aws_iam_role" "scheduler" {
│
╵
╷
│ Error: creating RDS DB Subnet Group (aep-demo-aries-db-subnet): operation error RDS: CreateDBSubnetGroup, https response error StatusCode: 400, RequestID: 03ce7e4d-44c9-4e3e-aa88-3ac07591b0d7, api error InvalidParameterValue: Tag values may only contain unicode letters, digits, whitespace, or one of these symbols: _ . : / = + - @
│
│   with module.rds.aws_db_subnet_group.this,
│   on ..\..\modules\rds\main.tf line 5, in resource "aws_db_subnet_group" "this":
│    5: resource "aws_db_subnet_group" "this" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.logs): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 6faca7b7-7099-4208-9bcf-87795a3318b0, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: 9qZOy8VOBMN0kA4f_bdym4x4fLi7emOl4lCnNUJf3az49YMxnhKO60clRPUoM_dibpYJaFNL6JCKHrSOaos13XsQofnZh83s6mrBcvoIbg_fztMCcy1kNY4YXRtIUloHBliSYfWIoSM2Qwz6fZn7SRUy7sKck07S0BUgDIlzDPYRJJ_hWMoEGv43mn_qGEl9BDrmGQKCuKeHboHpYuPLr2sz6A9a0h9y8AfQ2g-SC3RXxcB9VXppulYqxiWbHkp9NKE0f6GLqP5E7qsJzMpsltsqUVw6nu1ihY01UhnebxH4kADI48zWeREtXtpWOsPZgg9nudBdHGYnjR2VRftWU03XuHoJIlq3VulNZiZaN0D-tnvvIWJZu0fpWIuN76qYjcERzmhd61Jw9pzsfiWc5O-d_fv8d8HoHYYCuxAgkwQGiDQB7hEhSPcXwbhV5ym__23SrMWdqMVwZMYHJd_1XKDiMGSSQo0QZQ2AtwAWectDzB6VBheHDFJGidd9FbI03KuY7QdrAJ5LnttplO5mILuXT-zCPgqqGU2HsLReQbBX9blCvVwFgOIulcm4K-ktmM16ab0J6OrY3ivqD5iT4ed6fsQtds4N-ia_kGptkdkRwgNVvl7tx80m6vpb7-ofcWBJwy7b2K0LPe-BhOL5ds8OclnqRfrU3_-0TosvP5Grmi2CMGgAGNS86HGJNmqaJCHDKJDt-4I-tvYxsOkY7876Pi8Ig0qZGrqIDqSSKMvWIrnB1G-k-JG3aeTvmODsF2yA2wGwev19Qpi3xGmVzQmDYkOdYfhb3s86JhlLr_WB-1nMaVQ2qSL9Yhs8uwcgQbRg5ESNCba6GSvE3wqnKnN-HiHt11Be2SKlLQd61uWEZjoe0KekJqCRbsjQOaY0bPdH5oMCL6hAvE6warxFa_Cc9MVb64q8Bd-d0UqSwldPnfpplh8n08a4eMCtknDo7UogyJN1tk3XTX9V6ffnkwwrrxQYpHp__iIoHnC4823YLl2TXjzEYe3x1Jhorw3W-IL3RFfH-OgqLbu1h1sbOvOy9ct16Kji7EOyR3Ck4J4Y7GR8YPqMaxnHcAF4TZwMXJaRIItkLcwUvcTqNI6NHMLk7JWubOq9cCZ7G6QvbBilFu-cyIqaie9F1HuJMAoiqumiwLvZjyznMpCZ22pscb7FfOniFkQXGL_Rrx5QMVaNNmWqZiCoGQ_QaIaV5cWaxo3-aB174JGu1RAylRUehCd8mECovD8CNQxJ3WdRODf8L1UfyWmHvwAINJxIqZkpok32aJ02v680UOuIExN1P-mpf1627iFEy157SAyKcldzW4NufMb-wz7_hc9lcrdRlanqnQOq1RK-Dt6mSuGelt8BVhjNdv1D1PIpBc_fsvnwUJFvxmUK9uWKn0l4CTp8vOjvokcaIb_gA4toSzzpLiQAibLIjrU6w9N3q7BPsNw6zLKusWkGmV5kGcdAjWV2RaNeMd_LRo-X2DMai-YTR7SFSHUIsttHO8LOuuRsl53JLkH-VPZqFqyW9buIY7c
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["logs"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.sts): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: d0064976-18d6-4507-bd2b-0db474f9af61, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: kv_eed-VzJNhCgJf0bQlFLi9ip8pcJIFt6Px0Gq6Wn9xcIn0YLwCqT3SBD_ZKPhFLyicyNnGCaW2P26FRfj8bJ-V8SxL68rDFcdNiOJSw3lTwrcNYIMDI7YC1RtSqNWy1N7-CTAQV1KryNBKoxZde6h3aolGmuJEjRb8tQsHr_R_bfOH-bfCysAV_-B8tB7NQBdKUYkrOrgFKPUpLjt4LiiNTuhRaW-OCkS2WSWQ_51T-S8dDyhFFHs_mGWP0BEgx2MQNH68IkisYL04KGQViaHkHWuZ6FzUB5_xinDSCjmRmDLiFsyP5ZFZ-47rcOrjUgsoJ_2IbNfy4g-qct-CHHhE8w8v6O_X2v34VF-7059wi82Uny-qp-IqSasAVhgCtpGsaYNRylI5n05TlWDiza_KfJnDZL4S1_gX0DfhNJhl9MbEgwuAGkqgcc-szag19NKLWpJPALzhcGXU77k2bEHJlzxAAXd-Madqd-426QTo2TvJwvWYbX-X5Fq2W4HncVdCTLm2h-w-i2K1qqW43fu2rdOvBJS-cEG4OhpkMJ5bGI0nc-LjE43hrW8m3xsT6l8yYnO3GFL4KnD9ehnki5fD20E2qwofpOBjReD9IznwdQwRBGpTqMDvWwbcOo6kW5c46KRvbnWXKjicc3uVi7sSGH4B3KQ777Q5jMQBzAdKoInf05841NPGX9T4Oog2L6hfAMC0EbWBp2Dk1_VCya1wK5Zn4bgFwO8g3WlV7NgfJ5zg2iYh5vBRleOGlafTNe49W98jz8iQ9sUKsyU9SJE9F0pAuTCGcbJv2IAd36DXHSZn9Wh5hsFe9cfxld7Vhbwq8RWv_GEpGs7iBRktaOsTI_LqLmxJd0mjnnQfTa1in0WITV2WE60rb_h6B64-I2lOB4ZJq8aMHfLC_ZjJ2_4M6Im3ZAhR6CcCcmTz_pwGcfPOuM2-b2lmnidly-QvGzgSRta3TeBCAZO6ks922Yvk52Qg3UxxD2Y7X0Yqu_uGbOkcAOIO9Wh6vyLV8E-fvK3nVabNHqbCsytL65FXsIOO1ftjHutdoI9IYhIYfEVPQTsgCd_TbVZ0TmaYCxOM3yWa-oUaMEDNEwSibw8HQWNwkxYPaQEfGf0VdPo2gMmP7wsW9mqEzz6npN2l7BWSPBckb1vV3IqYxEqEGeYi5ipqek50hGKWoSJFs7N-6dUFIOchzd0scNJc7VqRTgFo3DnmyR0xmzyPic0tJ6CNImX7Xi5sHEZGIKWJreAcoXQMIRxSZQ0L4U5sVlSpRXsgWQpU5sJ2YfX2rfb54Dka84tToFk6hBIxgscfn_DX4WQDGScDIgJsfO3UI80RAt39yXx5q0Ncc4-5jIMm5PppyhBCY3zdhWVw3hRRestSRlLg09G4JXgKvNSGVwmZbYPnMTVOqtFcZdJTrixEkX3NdLQuIvlv_Y9cxBx823MVU3d5N4VUcBKkcc-M24NiBqaC-dGByJ937sK9UBizJAy_ag1xUL2gnOfx5vZiDtz65sUdHAKdbB7B_ZlawC-A2w
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["sts"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.ecr.dkr): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: d67ce44b-7fa1-434a-9652-6a924332e324, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: Bnoxloy43lGHMVo8Ss-9rTEROloeAuMiFkeZycogry3ZBsmqx03OyEu3kt6H0EIcTjpf6yKHT4A9JSOiKNzCRQlMluhfvWbdeyCUo97BRCbEAY5VVUMsbP6pZMiw4l2WM2hw-iKWIJP0r3q7JGlAmxpwzpa0ENdZ5fDOsBxXA06kaFLLUo1N0yaNhX9ARr0-brlsA3y-T-yEWVrCNR0m4dHDTRO-_-DH2_poFLe9cXJTcN1o1qavTNRc5eJCrO0kbaA0hfNuaLZ1xoKuzfgIKQlc6Rr2PjlWFQqtjxhlQoYDay6pUFlg3LM-J6KFJhOVAZiVf5uQirvc6ydVaJIVQv3-DJb1ni7Cw6A8LsONmtb3X8CX1i4jr2q8KYVDpl8Xt_KiKV6ygwUKgh0TuC1z5BMp-yavr-oOjuif8m4y6BqmIWgd8tYTqidH6qjZHL7VNKzMfo3t0A4rjRVx5rHvopnbEAW23uDhvMVIyYkN4PXNBn9fjsBUcDrwCvyOrKfHgUB2JEoDe9BxwmgBblO0V9CNJvq4BPzajNKv0d3FlPrRy9qwRxKmCLcNzarqJGfrdtUBTwIrEINuE_-NSY4u1ixCDHqPFLWfLyvR8YceIdtgDS4ub3pl4GhzHKRsFGY3fTPx4zpN6TqAbKQ8ofmws1__V6BSjZI01KSHiEKm5xcUi3q3d4mtWlvGxcWIhf3JqHfptUtbVXkq1PLRU6Hn4rHgAQJJyOuDDvI-ZTsBbx0yjlaw2hLuzgX_JhCzQGoJRBUSKrxlLE3iRRoFOR4oCKVQcStf2t-0tusmbJ5qGa5Qn7xIma77aqbeP6dSO2NzyMAOYWjZcv18W5ktghI66hXpwBgwZ4yagAkcGlA2yfR4Uhoa3jOOvrQJV0R8cXWc3xZGlT4IMOI7ictQ9LUy1erJa4ABbesbwapn52zz2_EMM21i-8IJjpaH2FM2uiC9zNs_Hu5V_9W13lXSu5uxAyMCT8Ob26n0bSP7sxVv0wn-U49nr7q8MUVvCSf7Ul9hcYHXRup5u1IIXKLF3Wk4MoAaGIUo-ck2idnQfgar1A7f3GLW0xmyKzn3vDb8ccgIL1F-0oqDx7Ie3462nXVKnpLF3lZWUWAghSZsCkgb5Vyi5epw92_dFHOWQboyB_QxAePAg4uB9LFOLG65HoFd_KPXvuwiKCn7jmRUZm3kSxQbjOAaxZM8eSZ7n7m7iUDkjNcCs4snbg333FUDtZwpXhV2jivSNKkvsLJVqewK6UaBJXqVAIg6Ykg2SqA8QD2bJeDSyYLabw2C0DsILQbltSkSvNZmtEV4Xf2rLGhAVLp17bqmNggSsU1GV0jRk2fhCIXnuEc-J0IHm9YTW39ErVqoBWSVaL_ux0945GxgZT21A6uZylCwmkB6GDBpMBhvZe3dI0RzEKOCFsums7mizaP_Hr0StrdDgpKV2lzt62uA2cTLaMT3K3KvF29L1sT5UNrIvRZWUK7sanYIullmcB009H4KwKgdhUg9ww5ECXOQ_YDF_fkXL6lMozxZ3OwJ
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["ecr.dkr"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-agent-runtime): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: a4010bc4-c40f-429e-8b2e-8e1ac993aa79, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: DNdb95lF-a3msmsMjxv5WypeiYLMEMMQ8MKhoHrk2fA0IrZqvm8LeAHKLepMaOs2Vhijs_3i_Ek7qexDizkz35Tt8MvfeMOuPYOCHygd5rzrAzTdj1bsRj9bvHOCcWnEXykgpeSYwdF7heeIaLcsqZTj7xytZIwk-yo-PppQFK9zXJ7P5I24b8Frfn9q4Lv6H-o2ghFAGoNA24D-wvhZtF3qjZ4glAtOvEwGcmbdWXEhLHf-xtSyeIM04G8sObNNyfa_V05UtrK-VcygsrokWD6gDnpy_zuqDlJ2Xs1aBK5FBLGJ_7QDRMoiDi6HNbCrVXs8VUxrkUxkvKXRoJGxbrTOHUhBoRMCqdcI84gkPY6WQcxJWCdHyO89kbO-zyhvwsLhL8CpboKfgwxQVoQ14KxYPE74Q-hYFtEiDFQhdDnwxcEvxfOUXHP4YVz650blJ_XMF2z9jSx2Wxz1j6JPbywWEptPoaH6LfBYzxM0_5Uq3jkWMc6_YbPEyvJBI0k5jZ2Xfm9mQx8uBuqwLIE7XF9gafGtWdz0g1JjtRSgo5ZjfM1l3gxhVNGZb4DDG2QIuUdQrarjIMbBdV--Z9XUQU_orUt3vKP26MNmBIbKcMF6klf7dQQj1UiH8vFBLFpnci_PoRuAxqf82VkfcrKa5cWhPjl8rUBjJ1s0ZwTQnw8g2RAcWCSyqUT4S0uufyxKYe0sZPPycZXuQ6czELvQXSHvOGg6QIs3lqEHlFPq0WxuTXRAHXZKc9K4bFq0zLDtQV9nRTU6sfhsSC1M8wbNiCd7aaHX_np9RYTD4d5RuRS2ko7fpl4Wn_ZM8ACcIpmjmWSLnIPPgkRcvUPmUzmLcFypLx0-PtezrgL97ezdfXyoto3_p7tN1-pmrrz8ORwyemi1_3kcjPLo1gBrZsS-SwJJYStatIGEkKumJhJQNzlFgzmLi7Zvne3I_LtqhAtv88Amded6vUsIJwQnmbbG0nw-Eym0fenbRpPFcNMTMQ3sF18sunEt9zrvotFS2dYM6ueX2xAWAynoZY7Ue_X-YMy9YxwqybPTKMFMZtrmeGa4buYVIB6MREOIzsRMTsXVpPiy6DXWJFfuW8xfiFlhx8_JaysG-tO0PeynFDb946Dw5KUbcyRXj0mh_YfC9EPRNvbyelexHhx_-LVhHKm2Q9bn3s2HIwudy_7HeHrZhMuqmIDZPnUvmwyuKZN9S8usnXvnRkSpdjzsTfQc2j3TKkiSUEKF2C8eDDfgCbQBIjPOBy2Gn8bICkjIospQqZfVJJvJP32pfzE0ztDtFh98G2UkFtkxKgS3_3Kxk1wQRaRn2pb_E4UYjNDUif4UYU8AVYe8cxIYGMYjNVHwA5_A5Jmf9qugN2w18LErYUMmrUlLRK2WuZJmAZ7yDOW1Z5WgjJ3a7w62cyAksdR-FBxlMNZLI-me-Ow0Bv7ilIWsU23_jFm4klv87Z-4avFWqbZNo6tqvFzUbpzSkcPOvW5DT81gyHhRP_hIpwXpk4tiUQrZi-2hAsGD-f9wQvyZFf0HMISIzjm3M0yQ
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-agent-runtime"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.kms): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 2da5969e-4f88-4067-b64f-5a0747586797, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: nRihMhrn0K2s4rbhxb4HB0hdMWdWnvgxkoRXgHC0FjKperrIZ0bWUX8IVIQDFe8sAJLxgtdmFmPhmDj5S0J2WpjOajA5hH5sbPv8bia17PfHz44dlVbldRpPo00uKz49u6oerW90mhlUm2_Feu7_JC4IBV-UgCg0PU7QkIinoxGVJ3jcp6A3OLwZzT3fFzAm0QD6m_q1lQktYTiqQYm2_cCdojgi0gpI5wP84Ntvg5YVYhtZoA0rTLTuxClrme53vKQjEUWh072b3hI22KFvf63S4FrkG2QcJhRqu7qkvFRa3K60v7-MhauekPeqI-TM5EAfI9dmH5uXzMSWZTNRsVk5VVjLBZPNQHpNbHXr7bbup9wsFS8rXvyu6C4QSx_69VhPvi353u4OKtFqsx5wcOcf97AimQ6Tay1T5SskX2wk4c6gQV0JjTjR3kvHO-1IlCdGvUWzfeA1ccZnJQ_P4Yi4rMQSnqNcXYepBLbIuQ6JCA_K-yrze6aaSpCkfeqpwq2VJ9t6h8rxB7n_5Btqfhqr4RqaBkIkIk3LutjZCcJfKhFywpELXluW2tjHi1a1RGLQrbsRyl2saN7w3PS0GwDQZ5yAaS5BuU397-hhePUaAwoR17sqDr-fVD2GxixHceE61tl5R1ksE-Yi-2jP3-VK41dzUsl1wLY4xcaMNuKk2vqkShfL0wQ22V9lvuvL4On20O0MrdoSb7YoZtaidG-dfUZz-NRZU1F6PYdHFErIfgQGm0JMYzcWHKzoDZrs3vxRtvoCRDr0_kR72eB1ujYuyHx1f9Iar3UNe3_SOTCA_bb5fYm2cQfoZEDrbCanIBdtjJIINXOqSxTaZ525uD1iT37gCHSa4iWEmHvYhGDHiU9HV6HT2GO48FAh44NvF2Wbb_Mk8YaTImDQ4SGk8vbZ7gc1gDyvqy7_qEpfFT7Q_ICt6n9VyU68fAwGZMkuFLcqjxnb54V32QzahvP_2WaeuDOgwTu2uP5ck41YhO79oEqtvCOlTO4LVymQZEeg9K8HWwgqWC0_jYxyv5OeCfGew_HVGYahgMCg6JnO6ebiAnri7abzJDeEgJwotSY383_pIyNgcwIn91YEKJmZWk3kv0SRVnMWpVgQIagf2zQVLrZHhRHzIQUQkZms-EkLSNUx1YYM7DE5Yv3MPDKmSIr5_vSqrzap2ABjnY9bH7oJkMJCO5P5kmC_Ikjxy5Iskxrh6_7GI0JjZYJZL0JbDOMQEDeoXSOUKx-cywXj-y3yiPjy10trBv2wF2aZ4EcQ-QA9N1z0oHy7ubofj0N6w12z07tF1ZwGNGm_YdLC6OZeFm5D8zqgU2j8hdw4VcfTQ8vcUKuoPJqYrhzmBJqgH5T35VsYbUyhPREQVoTUy88ht9DhoCdN5wLtspD0gck0jxTA000bumaJ4N_UbqOmm8xJkydTUuZbDuMgnDByofcT9_OC28b9dxGaGQ0_A-LEdgccM7jP1EhAsj348rDv9Tp8HTE4bEwGT6-w1zc0wCBJcNBa_GwAMBSU9zeFog
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["kms"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.ecr.api): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 033648ef-53e7-4e30-abc4-5960b6e51901, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: QqO4cIc5zpjD98qhSmEiKGrozJo1zQba2zs4iwq30njc78L2uc36mqHo4wJ-mH3UwFQHCimGiiDp4gZWYkPz2N5pKbDa4i87J5BaroeaHB_aILapZ35uXTJjQ5JNLKvH_bO2g4gygu3Pb9iSJ6oGZ5MC4xqwo_vQmfQ7KoXVemG-zmFNpFTsEopoXqWubTiOIzBGtR484cszu9O2MriFV5TIrUIBaX9d-CriIvr2GeYCwv9Uw5jhv5LjBTR5DY1sbQbHrSyL45GFg0CdKbb4Kc6tpWKHw5FOB8vU6TNJLA4Dy8qpgL3FiOLRliuDOWCcU8yucIhyZuhowx49ERksF9UBJTCyz9kUUfddkMDXqMRaJhmZ_vh4gpPRoI52jM5mdJy6hxdT66Ixo7ffLKJ1zLxZ2Tkc3D7IUmyb3YKc8L1G7h_Rlk7eqZqg2OTo2kyTrFMEMGmR5UNKzIZ1eD8LCGoFBj2T17dV0e1_e_7z49C1mTxVYmETb4-Yzo8DKcQ13Mroap6wE5p4XgNS8T9xn2lKLKcV05BE183eO93KItxbLtRTCbVPYJ_iBVaNNslJ4flgypFUIiyks5_xqvoGNRGIAZxODH5taK1vmANZMii5BgJTbk-CpcVXrNhWjdNWEDiEdg24eidRqxYIzta2YlBizgZunmCBxXJhHjaAG-Ao5BVE9RZ7GPyYlYziX7GU_ExRJM6H6NU7R2j2nnOfFn6VXrQjfEDdS-YsacO5pClPvQ-2o9BdfMhX8jfmZQRHAErTuD7UCp_Be9ZPpI9PKG_1dIwp176Hcxu9KfihwLqg_t-IsTLiAE0M7nD__on1bC7v1m2i5RaypBBsRUb2AlyZCEEUqfw9iSuYUkk4AcOGITQQICPFwnU1OQI7_nHlggRuZ33XxilzGNEiB3sj0GCQyd8G16vaPI3rcTw9tbWMdlQsuisChPQzAZIb5nseYT0eNtKQ18Qd0wMUIwoTpANgC_v9AJc-oEtFLBez-7-hJqnjZ-bOkEcQc6E0xpxICUHXGkJCzhu403XXq_hnXQ3qtYSHKRIuOvilgDdozDZwrZVpzTlUvUgVqii2qWUplf85TzsajpGttvs4HsVjqXbct3Lp9D6_qrIYDgUibTQIuRujcny2x8iprPfZT04KdBp7wGfFazEXtKnT3TsLT8H0xJr-ufxT3FjVPNgVBrhsG--EZU0S3GOHjckKQVMFTQwiGyWbL7TKOXmOQwTuFj8R9gOWXWE23LZN5pPQawJaaSmIGdTzVXRxPikzWGoFg92G5iJh8SDjSxuquPI03D5q1EFgUPj9gdndhHinJqaRzqhhU-QjAj_aJdABx0lLeX8vll1j26qMlPA2gcAmmq45Lf7VBVru8UTQg4nQVd5XHVYvZaQ9qkNzYEgMMyPAaxNFE0S7wtgjuF-zdz9UjlOXY0FL25GmvJhGOjF1jIsU0fLXQsF9WUPADpw0W20ovPoRl89j3wdBXZ-ANXihMPTywDObkB07GEpCJ15qNVOgJvc8cCiq-90377qM_GnsKw
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["ecr.api"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.secretsmanager): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: fec556b4-3e09-4790-bf34-3aa3e4dde3c7, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: FeeQEavX47VCRQnXeMHjLLF00R7v5rN1ceOrj3KEIZ5gjnWU9Jz-Uo8I7W_f58Cy26FcT69zN7gmfkD6rssyPbwoG67xEk4gdW8aDU5PKI84Jum-WLP4epLE-TXqMvYQs9WOupa56psqcBdVOUA1ijnURX1kzUF5Lc764_qRCeVjBrXidB0Jsp0y8MLSpAJu7dz6rP1xFHDzmUeGhCQ_l69AyxaSrtvX5Rspsui89jlFBI13NwhcB3mqr0aJ0Ct-FS8ZjktrkMAwLi0qIn_pcDIGGpZJ9h7ZgCUVwHp06Esax2JH66OM6H782TM_xZNgQaXinPOH3RD4E4QGsC4epjNwFROBT41FZeDkpRkZ2uKnQ4rY0nRfe0waaMyl61Hk3AyaSdWdo8WMLYrrWZ_0LaG7NHx-LYtMv4VBIcCuW0BEwmD31C85x2WOS6vYp3epsehqg8xLoJMrKeDtMRU_-vPncvB64KcA9EZzo00A6sz1rom-bgon7ZUOuYNUTR29XI4BxVMhMbO8zXt2tnwVxNggqCRL8RMCH3HmyuBnIfGd4AEQFCjQacjyxxyMfEptskO2yD_aPt6zksHokzOnZYjKbeDz6pSGcM4SDMCP7HE9pkA6sKxmFLckhvs-662CzA2KDwbnhiLY3oiU0-Qb19GU8nqFPcgk46Zjd6-soXbUnxDKWbB9pf_e4mAsf2c9Lc2YeQhy8ykEHIC23eSCjI5sQXwcOPElZwWpwNxmxz3oDl4y0DjL6fI_Ej-_WN6aQTf3ZtYUq5glm6jogqVp08dQN_x3pAP0db8bRetBxkTHR6dcdCwXnbd5Nm9mlxVGbxh0cR33GfPxriKa0WbC5zWCI82ySDYbh3GoiEWBVpmPXQLqozA5S2UmR6dUpBnbnhjSmRX-9T2osQb0_uvnp16-r55rY36LgNVycvcJMXfSyPZ9jXtSKpZaGvb-HPuLv4eSyAiGDQRKAQ_CCLVxKOvS0L66zoA1mkZ6777jblVkBDF_XwagB1r_l52aETgfMJZXin8WAOg3hIm9b4ZFe6wrbgARhvuTB3CEl7YOUG0kT12O38R988uuokDoMyKsiHZIFiEiKY1jKHuJRRQJk_4TWlui1w1BwiaJiWtwk7lY4SOZfr_aH4oVKz52lVv4sJiJAFUMNovOzNniwT7d7ak1DBrnWTDqQWnYt-LoThQye82eJI0a4oT5lihIF8Twx4TioD9KxZ0g0nEUPFZPSQYX0W4zsLLkp1wEfyBn6p06wZSEMBq5pqanOjmil7azdRqKuQbZV3x7g0C-7eq-YE4zpEtsG_cumbsulzqV6TzycY6-0huRyqX_OrRKe5umWpvNQlvnaAz6GEn-qHetjiY9H14yQsNqFKtNloYAmzRVXk1CLR-6GsboeBL7Gz6BO4hBKPiQsOgYrjR9mvqXDyYtYS-FwDwoXRog6BJRkfPXh_jW8HZGc4w4BRha7P2EyHCf_D4k6wfilEOty8jRmRL7bt1alue0mjhPDLbRgV14ggVM-8wObTPUHZz9YzVBXWobUoI
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["secretsmanager"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-runtime): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 28d4aaa1-d345-4ee3-b85e-5fc258f4e14a, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: 2c5pru2vKTLCBsXEo8ow17oRhN3kwnNapTz0UwfQr98_M-gt5wVM4OkZ4oJB8YZ-bTmtijhO4pkO3A9pvCX3ujWHhX89VTfG8XINeLX3bkR_0-NLQAIWRY8GjiRhufDeBcLadgwwXLgr-UX8hjN_IdPezKevOwRCI2qjDY7fRalh2iMNwIrNFtZ1_RCod57CaJTBpPga7yOHN1ZjDYHQqfJQUL6R_i4iDx6vjNx9aN0D0NDm8aZNT5jp8Yp-drBqUxt8kn6xZ6ST9tUqSZYJuyO9ApI1L_YjO2S0TEuvZlqojsFKmTOwcpzqeDv7QmoFi4mXI6CNl0SSbhg9tim5Kma6Rmdg1qJHp6rXB3nW1aYr08oR95iCO-xsCIbNgGstwonThGK_UCPTIA63CHBB_hNKgFWI3aspjyweroqBMfisOpKNFNFWDtPJZaAJYhzgL9gecKuxz7-3GwrVuSG0jsWYe2cUsMQTMaQBsjFB5WES3vynX4w0gIupNrKYgOOPaoZLiQhw8fT6OMoYeqEXgyhvtdAg3Ybx4QfnHvcWWmCTN1Fr7v5Jip0YtjE4NQxCwKXaUgyn7WX_4L7cSXPcZhcgmoxVP59p6DbXUzHk0h7vxR7hTxxYf_fXfGl73dgP9E1x1MLfYUuz7ZPffeyToWzQu6k9EkXi3njxSxXUZ1X6AYzstvDGJd10cS8GBq_cNowg1iWnxe7wGs0uySbG8wTdbVfw2dSRw3usxS2u7WVQ6wBLJYEQXfQPG3VSqdABIn7yJRJjSaI4VM9suMoG6lCc56sf_qDuefPmaaB7rnvtvtgVd1yuJDM2c1Yay4Tb2fsrVls9UesWatziQ2TLCIlRiaMKmEFUIwfIK53NdzA5GuKKYXCUyY2mnQaMl97OLm_ZbwHumDqqXzzoVga857irHCF7PDuOXifMRVRIuLjErsqciercvL5MyFfjhyLmDvr4ZDTQEE0ZrOC-s15cZUF9PrWyft4U5mFZCwmVr5ua26LpZ27SVz7D5QMqVWs4lE9e1SO2XgZFOtzjC7Fi1TrnyD4RMzJBYTRl8HSysV3mmVuhTLPoaWceAAGck834vqXIpbv9RbfoimTqIshIAIe20sABqUi8qKq0ufu63PTad3ZQS_CfDhiy8PCJU3HF1vic2eEK6RTb5TBcJBbE1MISvGUbTlLmkuCqmInFjYHjOTWCtQq3898H4gz_Uk0BXif6GyATfVMH_qYeciKG0rU0UzF1zKEXfYAMYhOH8Lk9vpFeTqmqkrteDJfS8ly6jDuSnEFQFguPOv5hluABRB2kuDLYmBL72BXBLoQwbS_KuHOnrnEoYjTqcAqcWj5wSF_qZGSpnX6c3ODeSS2gbkifyTAqdrCc-dHbCUWq_t5amY-5uCv0cGq_87_HdLv10UOh392ekYaXlU5-L1XhIT1CkpXpuyotgqkjgm8tlO18cX8b8zt8bLdboShdanVa4D22GfdS64f1o4NTWwSNVUVz6g8Ovs8uuCWWRdvUj7s8fQMjUulWj8sKrzRRlf7JYL3hL6s
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-runtime"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-agentcore.gateway): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: d4bbe17a-ba5b-4b92-9018-075850da6093, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: cvbWGK0Uy3mIy1SNgkYHug_8htcfcBiFIAlQVEQpDxwfalOydo_ACKwXrOIz-yxbqSWPwZDSy3jS44mV4FOnF9MmhJ2REGbKkdYTweYS7DDbbS1VSBG4QjWezE3HC5vTiDt1vDZHgjUSNFi8b7JzFwge_5sWK_P-0Xyucvi4jf4RHrTJ2anRlFBdm4bcTzMyhT86itVtzWd-mO-aGwhu4Dlxe4UEkerBGOtJ6F4TomjMkgywP3DDHCokIzW8EThtxrkLyhWSyjg__FQXen5cW4pSw8rP1Y6YPnsKQJC7vQX56mqjuU8MX_nLZJp1hdXgmleKmq1bYinyn1rGgKht8uoHDh5WpCmCy13z-dCTcJ-fUyNJ_iM-UJK17IXMsEzemaV2lpDX_vMrQuE0mV_wqHR7L55OgA_OPjkkWI6SS1I_h7N0fqsJFKy9H0eSjSzkb2XuhaWXIul5yuNVD0m6ir7EiaXD9MIXPb-XSnGVLkMuImPbOSDCxEo5i7psXHwmJn24Pkjpx0bYZ2AxQY6JJIPGlNd0guyr1n2rUm8NB5phd-N5C7Q22IUnuIOwjzmAXvAJuGWJD5Z5_HU239nSK9VfBKMj3KmOJD8MhwdA-hQOM_SXhRoUZDZNDcsgoJN_6kvvBTyQ5_sOTXHK83mAMUB5ucMppG475GbBJ9HSvd2vN0idmmbcBmGYs1O0cwBNrg3hE_-_JJGFMzh649u9GEUiyZqnuaDxuQvD7RJM0o92IHiYX1uY3kRoB9UfjSwzmfDLE8izDN0eZEL2P8gCOvdna9t41fi3D7NeGWykXuHiiy8OFqHwP1FptXvDd7Il7xjN_XRC-vjEPwB6ZI4qreElxk709F3RjbM4Jd0EZGwKyCSIqFO7TvwBKVQslipw7o0S0HAntA56NrE-8EbXgTsy86TVnIdLDRBR8CFnWTHeIkpC0chLw_W5-MBy87rrmyA6BFE9Bh4ZFF7njHsbpSVw87CIgH1ilVAptCHnU3y_Drf3h1HdInd4dx_qqReN0rX8Ps8wr8JMWtI_kJvfTRPElCDZLikTjJrSR87HLqgbOb6GIg0cV3pquoaLSu2gH3_XFN5pE9y6IeeHUwJBHLR95xMTyyTRfl-3YDANLJ4qqEqEwCujOKMf6uSvOxR-hzPpQnKsAQ0DEiIQTyQAmXgEGMzwzHb1XU5IWW0a5NAMJdf_LuCnGN28dWIKoP1Z0TheW44BmMzZxSQDA10Vo5istC0c4LwAaJ6tu0bNYv624esu3MOHXk_GQbLPlr0vaU5LajEeiCp5JJZ5-Eds6SUL7Jgi7zk4U5QyWfNwpwnzHhQWH4LSwtZKWUMZUWjSmmnO2knKfkcq6L814MPKTq_q8rh_TD0q52QkyTIm8h8PxMKY26IJYqUhsDS--TZbyNjBLAtj1mizewgNCvBhHknItjv3eC2OlJJuTNra53ONpl9GOgtSqSZk_15Zmdypx-pAESdDlv1b0OkJH5ASM5F9EQkwljiU4KH06UpEqq4MVWm4xX26rZUmLvYLMofuIYr2pBf4w7yP
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-agentcore.gateway"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵

C:\terraform\aries-terraform-aep-pgsql\
