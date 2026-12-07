(what ECS has been doing):

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[0].events[0:5].[createdAt,message]" --output text

2. The newest stopped task's reason (one command, no task ID to copy):

cmd
for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[stoppedAt,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

3. Any task currently starting:

cmd
aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status RUNNING --output text

Send me the output of all three. The stopped reason (command 2) usually names the exact problem, for example a missing ke
