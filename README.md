ndow. If it's a new window, set PATH and AWS_PROFILE first, as before:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan

Check the plan before applying. It should say:

module.ecs.aws_ecs_service.frontend will be updated in-place
+ health_check_grace_period_seconds = 180
Plan: 0 to add, 1 to change, 0 to destroy

If it shows anything to destroy or replace, stop and send me the output.

If the plan looks right, apply it:

cmd
terraform apply ecs.tfplan

Terraform may wait for the rollout to finish. If it's still waiting after about 10 minutes, press Ctrl+C once. The change is already saved in AWS by then.

After 3–5 minutes, check the frontend:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].[healthCheckGracePeriodSeconds,runningCount,desiredCount,deployments[0].rolloutState]" --output text

You want to see: 180 1 1 COMPLETED

If it shows 180 but the rollout is still IN_PROGRESS, restart it:

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-frontend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

Then wait about 5 minutes and run the check again.

Once it shows COMPLETED: open https://aries.cloud.aep.com in a private/incognito window and click sign in. On the Microsoft sign-in page, check the address bar. It should contain 15f3c881 (AEP's tenant) and client_id=833e92de. If it doesn't, or the page shows an error, send me what you see.
