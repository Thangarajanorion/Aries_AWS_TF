ly it:

cmd
terraform apply ecs.tfplan

ECS starts new tasks with the new settings and stops the old ones (2–5 minutes). Then confirm both are running:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table

Expec
