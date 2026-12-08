file first):

cmd
set AWS_PROFILE=aep-aries
cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.serviceName" --output text

(If it says the session expired, run aws sso login --profile aep-aries first.)

After 2–3 minutes, check:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount]" --output text
cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m

What t
