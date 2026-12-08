right below desired_count = 1:

hcl
  health_check_grace_period_seconds = 180

Then:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform apply ecs.tfplan

The plan should show only module.ecs.aws_ecs_service.frontend will be updated in-place.

After 3–5 minutes:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text

Expected: 1
