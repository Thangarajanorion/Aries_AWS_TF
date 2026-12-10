C:\terraform\aries-terraform-aep-pgsql\environments\dev>findstr /s /n /i "backend-bedrock invoke-agentcore-gateway aws_iam_role_policy" C:\terraform\aries-terraform-aep-pgsql\modules\*.tf C:\terraform\aries-terraform-aep-pgsql\environments\dev\*.tf
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:52:resource "aws_iam_role_policy" "gateway" {
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:198:  depends_on = [aws_iam_role_policy.gateway]
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:227:  depends_on = [aws_iam_role_policy.gateway]
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:255:  depends_on = [aws_iam_role_policy.gateway]
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:262:resource "aws_iam_role_policy" "caller_invoke" {
C:\terraform\aries-terraform-aep-pgsql\modules\agentcore_gateway\main.tf:268:  name = "invoke-agentcore-gateway"
C:\terraform\aries-terraform-aep-pgsql\modules\gateway_tools\main.tf:30:resource "aws_iam_role_policy" "lambda" {
C:\terraform\aries-terraform-aep-pgsql\modules\gateway_tools\main.tf:84:  depends_on = [aws_iam_role_policy.lambda, aws_cloudwatch_log_group.lambda]
C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_bedrock.tf:17:resource "aws_iam_role_policy" "backend_bedrock" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\backend_bedrock.tf:18:  name = "${var.name_prefix}-backend-bedrock"
C:\terraform\aries-terraform-aep-pgsql\modules\iam\bedrock_agent_role.tf:32:resource "aws_iam_role_policy" "bedrock_agent_policy" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\bedrock_agent_role.tf:82:resource "aws_iam_role_policy" "bedrock_kb_embedding_policy" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:20:resource "aws_iam_role_policy_attachment" "ecs_execution_policy" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:26:resource "aws_iam_role_policy" "ecs_execution_secrets" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:118:resource "aws_iam_role_policy_attachment" "backend_s3_attach" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:126:resource "aws_iam_role_policy_attachment" "frontend_s3_attach" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:149:resource "aws_iam_role_policy_attachment" "backend_opensearch_attach" {
C:\terraform\aries-terraform-aep-pgsql\modules\iam\main.tf:178:resource "aws_iam_role_policy_attachment" "backend_aoss_attach" {
C:\terraform\aries-terraform-aep-pgsql\modules\osi_scheduler\main.tf:70:  depends_on = [aws_cloudwatch_log_group.lambda, aws_iam_role_policy.lambda]
C:\terraform\aries-terraform-aep-pgsql\modules\osi_scheduler\main.tf:87:resource "aws_iam_role_policy" "lambda" {
C:\terraform\aries-terraform-aep-pgsql\modules\osi_scheduler\main.tf:142:resource "aws_iam_role_policy" "scheduler" {
C:\terraform\aries-terraform-aep-pgsql\modules\retention\main.tf:78:resource "aws_iam_role_policy_attachment" "retention_basic" {
C:\terraform\aries-terraform-aep-pgsql\modules\retention\main.tf:84:resource "aws_iam_role_policy_attachment" "retention_vpc" {
C:\terraform\aries-terraform-aep-pgsql\modules\retention\main.tf:92:resource "aws_iam_role_policy" "retention_s3" {
C:\terraform\aries-terraform-aep-pgsql\modules\retention\main.tf:119:resource "aws_iam_role_policy" "retention_aoss" {
C:\terraform\aries-terraform-aep-pgsql\modules\retention\main.tf:224:    aws_iam_role_policy.retention_aoss,
