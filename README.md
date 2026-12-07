w why:

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m

And the exit details of the latest stopped task:

cmd
for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

What to look for in the logs (usually the last 20–30 lines before it stops):

Log messa
