end so it picks up the new key:

powershell
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

It should print IN_PROGRESS.

After 3–5 minutes, check the rollout:

powershell
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text

When it s
