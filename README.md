d rules:

cmd
aws ec2 describe-security-groups --region us-east-2 --group-ids sg-0a314a84cf257d037 --query "SecurityGroups[].IpPermissionsEgress[].[IpProtocol,FromPort,ToPort,IpRanges[].CidrIp]" --output json

Expected: "-1" with 0.0.0.0/0 (all outbound allowed). If it's empty or limited, that's the cause.

2. After 3–5 minutes, check the restart:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text
cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short | findstr /i "Timeout startup Uvicorn"

3. If it stays at 0 1 for more than 5 minutes, see why the task stops:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].events[0:5].message" --output text

How to read it:
