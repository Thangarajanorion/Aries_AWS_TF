S keeps retrying. The events show why:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[0].events[0:6].[createdAt,message]" --output text

And the newest stopped frontend task:

cmd
for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-frontend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[taskDefinitionArn,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

And the frontend logs:

cmd
aws logs tail /ecs/aep-demo-aries-frontend --region us-east-2 --since 30m

What the result usually means:

Events / reason
