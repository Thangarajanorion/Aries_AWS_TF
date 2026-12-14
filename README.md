cd C:\terraform\aries-terraform-aep-pgsql\modules
findstr /s /n /i "aoss" *.tf


aws opensearchserverless get-access-policy --region us-east-2 --name aep-demo-aries-data --type data --query "accessPolicyDetail.policy" --output json




C:\terraform\aries-terraform-aep-pgsql\modules>findstr /s /n /i "aoss" *.tf
iam\bedrock_agent_role.tf:98:        Action   = ["aoss:APIAccessAll"]
iam\main.tf:155:# Added for serverless ΓÇö aoss:APIAccessAll
iam\main.tf:158:resource "aws_iam_policy" "aoss_access_policy" {
iam\main.tf:159:  name = "${var.name_prefix}-aoss-access-policy"
iam\main.tf:166:        "aoss:APIAccessAll",
iam\main.tf:167:        "aoss:DashboardsAccessAll"
iam\main.tf:169:      Resource = coalesce(var.opensearch_collection_arn, "arn:aws:aoss:${var.aws_region}:${var.aws_account_id}:collection/*")
iam\main.tf:178:resource "aws_iam_role_policy_attachment" "backend_aoss_attach" {
iam\main.tf:180:  policy_arn = aws_iam_policy.aoss_access_policy.arn
iam\variables.tf:38:  description = "Collection the backend gets aoss:APIAccessAll on; null = any collection in this account and region"
opensearch\main.tf:10:# 3. IAM uses aoss:APIAccessAll not es:*
opensearch\main.tf:12:# 5. awscurl: --service aoss (not --service es)
opensearch\main.tf:40:# Only through the aoss VPC endpoint below; never public.
opensearch\main.tf:60:    Description     = "VPC-only access via ${var.name_prefix} aoss endpoint"
opensearch\main.tf:82:          "aoss:CreateCollectionItems",
opensearch\main.tf:83:          "aoss:DeleteCollectionItems",
opensearch\main.tf:84:          "aoss:UpdateCollectionItems",
opensearch\main.tf:85:          "aoss:DescribeCollectionItems"
opensearch\main.tf:92:          "aoss:CreateIndex",
opensearch\main.tf:93:          "aoss:DeleteIndex",
opensearch\main.tf:94:          "aoss:UpdateIndex",
opensearch\main.tf:95:          "aoss:DescribeIndex",
opensearch\main.tf:96:          "aoss:ReadDocument",
opensearch\main.tf:97:          "aoss:WriteDocument"
opensearch\main.tf:133:# aoss VPC Endpoint
opensearch\main.tf:138:  name               = "${var.name_prefix}-aoss-vpce"
opensearch\main.tf:168:output "aoss_vpc_endpoint_id" {
opensearch\main.tf:169:  description = "aoss VPC endpoint ID (used by the network policy)"
opensearch\main.tf:180:# from a host that reaches the aoss VPC endpoint
opensearch\main.tf:184:  description = "Run this command from a host that reaches the aoss VPC endpoint to create the vector index"
opensearch\main.tf:186:    awscurl --service aoss --region ${var.aws_region} \
opensearch\variables.tf:4:# Added:   aoss_vpc_endpoint_id
opensearch\variables.tf:25:  description = "VPC ID for aoss VPC endpoint"
opensearch\variables.tf:30:  description = "Subnet IDs for aoss VPC endpoint"
opensearch\variables.tf:35:  description = "Security group for aoss VPC endpoint"
retention\main.tf:6:# 1. AOSS data lifecycle policies support only
retention\main.tf:8:# 2. _delete_by_query is NOT supported in AOSS.
retention\main.tf:15:# on the aoss endpoint SG (which otherwise only
retention\main.tf:25:  description = "Retention Lambda outbound to aoss VPC endpoint"
retention\main.tf:33:    description = "Allow outbound to aoss endpoint and AWS APIs"
retention\main.tf:43:# The aoss endpoint SG only allows the ECS backend.
retention\main.tf:46:resource "aws_vpc_security_group_ingress_rule" "aoss_from_retention" {
retention\main.tf:52:  description                  = "Allow retention Lambda to reach aoss endpoint"
retention\main.tf:119:resource "aws_iam_role_policy" "retention_aoss" {
retention\main.tf:120:  name = "${var.name_prefix}-retention-aoss"
retention\main.tf:127:      Action   = ["aoss:APIAccessAll"]
retention\main.tf:137:# AOSS permits multiple data access policies on a
retention\main.tf:140:# Optional (create_aoss_access_policy): set false when the collection is
retention\main.tf:146:  count = var.create_aoss_access_policy ? 1 : 0
retention\main.tf:157:        Permission   = ["aoss:DescribeCollectionItems"]
retention\main.tf:163:          "aoss:DescribeIndex",
retention\main.tf:164:          "aoss:ReadDocument",
retention\main.tf:165:          "aoss:WriteDocument"
retention\main.tf:188:  function_name = "${var.name_prefix}-aoss-retention"
retention\main.tf:207:      AOSS_ENDPOINT  = replace(var.opensearch_endpoint, "https://", "")
retention\main.tf:208:      AOSS_INDEX     = var.incident_index_name
retention\main.tf:224:    aws_iam_role_policy.retention_aoss,
retention\main.tf:240:  name              = "/aws/lambda/${var.name_prefix}-aoss-retention"
retention\variables.tf:23:  description = "AOSS collection endpoint (https:// prefix is stripped automatically)"
retention\variables.tf:28:  description = "AOSS collection ARN - used for the aoss:APIAccessAll IAM permission"
retention\variables.tf:33:  description = "AOSS collection name - used in the data access policy resource paths"
retention\variables.tf:38:  description = "Security group attached to the aoss VPC endpoint. An ingress rule is added to it for this Lambda."
retention\variables.tf:157:variable "create_aoss_access_policy" {

C:\terraform\aries-terraform-aep-pgs
