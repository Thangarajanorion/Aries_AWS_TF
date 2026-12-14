aws ecs describe-task-definition --region us-east-2 --task-definition %TD% --query "taskDefinition.containerDefinitions[0].secrets[?name=='ENCRYPTION_SECRET_KEY'].valueFrom" --output text

cd C:\terraform\aries-terraform-aep-pgsql
findstr /n "LOG_FORMATTER ADMIN_GROUP" modules\ecs\main.tf


{ name = "FRONTEND_URL", value = "https://aries.cloud.aep.com" },


cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan


terraform apply ecs.tfplan

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-task-definition --region us-east-2 --task-definition %TD% --query "taskDefinition.containerDefinitions[0].secrets[?name=='ENCRYPTION_SECRET_KEY'].valueFrom" --output text
arn:aws:secretsmanager:us-east-2:387340471575:secret:aep-demo-aries-backend-secrets-YsKZkD:ENCRYPTION_SECRET_KEY::


C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql findstr /n "LOG_FORMATTER ADMIN_GROUP" modules\ecs\main.tf
The system cannot find the path specified.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd ..

C:\terraform\aries-terraform-aep-pgsql\environments>cd ..

C:\terraform\aries-terraform-aep-pgsql> findstr /n "LOG_FORMATTER ADMIN_GROUP" modules\ecs\main.tf
112:        { name = "ADMIN_GROUP", value = "5d63fec6-9a47-4751-bc29-fd0ede423b8c" },
116:        { name = "LOG_FORMATTER", value = "json" },

C:\terraform\aries-terraform-aep-pgsql>
