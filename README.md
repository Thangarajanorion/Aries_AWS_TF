aws ecs describe-task-definition --region us-east-2 --task-definition %TD% --query "taskDefinition.containerDefinitions[0].secrets[?name=='ENCRYPTION_SECRET_KEY'].valueFrom" --output text

cd C:\terraform\aries-terraform-aep-pgsql
findstr /n "LOG_FORMATTER ADMIN_GROUP" modules\ecs\main.tf


{ name = "FRONTEND_URL", value = "https://aries.cloud.aep.com" },


cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan


terraform apply ecs.tfplan

