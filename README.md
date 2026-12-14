e task definition references it. Run (cmd):

cmd
for /f %i in ('aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[0].taskDefinition" --output text') do set TD=%i

aws ecs describe-task-definition --region us-east-2 --task-definition %TD% --query "taskDefinition.containerDefinitions[0].{secrets:secrets[].name,env:environment[].name}" --output json

This shows on
