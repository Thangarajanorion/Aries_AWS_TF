END_URL

Open the file:

cmd
notepad modules\ecs\main.tf

Press Ctrl+G, go to line 116, and add this new line directly below it:

hcl
        { name = "LOG_FORMATTER", value = "json" },
        { name = "FRONTEND_URL", value = "https://aries.cloud.aep.com" },

Match the indentation, and keep the comma at the end. Save and close.

Quick check that this is the backend block. Run:

cmd
findstr /n "resource \"aws_ecs_task_definition\" FRONTEND_URL" modules\ecs\main.tf

FRONTEND_URL (line 117) should appear after the line with aws_ecs_task_definition" "backend", and before the "frontend" one, if that comes later.

Step 3: Plan
cmd
cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created" /c:"FRONTEND_URL" /c:"secret_version"

C:\terraform\aries-terraform-aep-pgsql> findstr /n "LOG_FORMATTER ADMIN_GROUP" modules\ecs\main.tf
112:        { name = "ADMIN_GROUP", value = "5d63fec6-9a47-4751-bc29-fd0ede423b8c" },
116:        { name = "LOG_FORMATTER", value = "json" },

C:\terraform\aries-terraform-aep-pgsql>notepad modules\ecs\main.tf

C:\terraform\aries-terraform-aep-pgsql>findstr /n "resource "aws_ecs_task_definition" FRONTEND_URL" modules\ecs\main.tf
4:resource "aws_ecs_cluster" "this" {
11:resource "aws_cloudwatch_log_group" "backend" {
16:resource "aws_cloudwatch_log_group" "frontend" {
71:resource "aws_ecs_task_definition" "backend" {
109:        { name = "AZURE_OPENAI_ENDPOINT", value = "https://aries-resource.services.ai.azure.com/api/projects/aries" },
117:        { name = "FRONTEND_URL", value = "https://aries.cloud.aep.com" },
157:resource "aws_ecs_task_definition" "frontend" {
216:resource "aws_ecs_service" "backend" {
219:  task_definition                   = aws_ecs_task_definition.backend.arn
240:resource "aws_ecs_service" "frontend" {
243:  task_definition = aws_ecs_task_definition.frontend.arn

C:\terraform\aries-terraform-aep-pgsql>
