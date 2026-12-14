what you can test now, in the same window.

1. Are the ARIES services running?

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend aep-demo-aries-backend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table

✅ Both should show 1 1 COMPLETED (running = desired).

2. Is the load balancer sending traffic to healthy tasks?

cmd
aws elbv2 describe-target-groups --region us-east-2 --query "TargetGroups[?contains(TargetGroupName,'aries')].[TargetGroupName,TargetGroupArn]" --output table

Then, for each ARN:

cmd
aws elbv2 describe-target-health --region us-east-2 --target-group-arn <ARN> --query "TargetHealthDescriptions[].[Target.Id,TargetHealth.State,TargetHealth.Reason]" --output table

✅ Each should show healthy.

3. Is the database up?

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[].[DBInstanceIdentifier,DBInstanceStatus,Endpoint.Address]" --output table

✅ It should show available.

4. Test ARIES itself (this also tests Bedrock through the backend's role)
Open https://aries.cloud.aep.com in a private window, sign in, and ask a simple question such as "Hello, what can you do?".

You get an answer: Claude Sonnet 4.6 and the guardrail work through ARIES ✅
Sign-in fails with a 504: AEP's firewall is still blocking Microsoft sign-in, so this test has to wait for that fix

5. Check the backend logs for Bedrock errors
Ask the question in step 4 first, then run:

cmd
aws logs describe-log-groups --region us-east-2 --log-group-name-prefix /ecs --query "logGroups[].logGroupName" --output table
aws logs tail <backend log group> --region us-east-2 --since 15m --filter-pattern "?ERROR ?AccessDenied ?bedrock ?Bedrock"

✅ No AccessDenied or B
