ready there, then either it hasn't been applied to AWS yet, or it was added to the backend service and not the frontend. Two quick checks will tell us which.

1. Is it in the frontend block in the file?

cmd
cd C:\terraform\aries-terraform-aep-pgsql
findstr /n "aws_ecs_service health_check_grace_period_seconds desired_count" modules\ecs\main.tf

You should see health_check_grace_period_seconds twice: once under "backend" and once under "frontend". If it only shows up once, near the backend, add it to the frontend block.

2. Is it set on the live service in AWS?

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].[healthCheckGracePeriodSeconds,runningCount,desiredCount,deployments[0].rolloutState]" --output text

What to do with the result:

First value shown	Meaning	Next step
0 or None	The file has it, but AWS doesn't yet	Run the plan/apply below
180	The grace period is already live	Run the force-new-deployment command below

If it shows 0 or None, apply it:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform apply ecs.tfplan

If it shows 180, restart the rollout:

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-frontend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

If the rollout still fails with the grace period at 180, then startup time isn't the cause. Send me the output of both checks above, plus this one:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].events[0:5].message" --output text
