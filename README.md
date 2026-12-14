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

Send me that output before applying. I'll check that only the backend task definition and service change, and that the secret won't be overwritten.
