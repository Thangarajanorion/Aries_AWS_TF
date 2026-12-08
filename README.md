gain:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
findstr /n "ENVIRONMENT" ..\..\modules\ecs\main.tf
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"

Expected:

findstr shows only one line: ENVIRONMENT ... "Developement"
The plan shows only module.ecs.aws_ecs_service.frontend will be updated in-place, with the backend replace gone

Then apply and check:

cmd
terraform apply ecs.tfplan
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[].[healthCheckGracePeriodSeconds,runningCount,desiredCount,deployments[0].rolloutState]" --output text

Expected after 3–5 minutes: 180 1 1 COMPLETED

For the dev team (later): the value is misspelled (Developement). Ask them which value the app actually checks (production, development or Developement) before anyone corrects it, so nothing changes behaviour unexp
