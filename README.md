C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[taskDefinition,runningCount,desiredCount,deployments[0].rolloutState]" --output text
arn:aws:ecs:us-east-2:387340471575:task-definition/aep-demo-aries-backend:3     1       1       COMPLETED


C:\terraform\aries-terraform-aep-p
