target groups. Here are the commands with your ARNs filled in:

cmd
aws elbv2 describe-target-health --region us-east-2 --target-group-arn arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b --query "TargetHealthDescriptions[].[Target.Id,TargetHealth.State,TargetHealth.Reason]" --output table

aws elbv2 describe-target-health --region us-east-2 --target-group-arn arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257 --query "TargetHealthDescriptions[].[Target.Id,TargetHealth.State,TargetHealth.Reason]" --output table

✅ Both should show an IP address with healthy.

Then run the database check (step 3):

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[].[DBInstanceIdentifier,DBInstanceStatus,Endpoint.Address]" --output table

Send me
