aws ecs describe-task-definition --region us-east-2 --task-definition aep-demo-aries-backend --query "taskDefinition.containerDefinitions[0].environment[?contains(name,'INDEX')]" --output table


cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "index_name incidents_index index-incidents incidents-idx" *.tf *.tfvars


