st in the log hints at this.

Run these checks in order.

1. Is RDS running?

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[].[DBInstanceIdentifier,DBInstanceStatus,Endpoint.Address]" --output table

Expected: available. If it shows stopped, rebooting or maintenance, that's the cause.

2. Is the backend overloaded?

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text

3. Quick fix to try: restart the backend. This is safe: ECS starts a fresh task, and the old one keeps running until the new one is healthy.

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

Wait about 5 minutes, then check the new logs:

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short | findstr /i "ERROR Timeout started Uvicorn"

If you see Uvicorn running / startup complete and no Timeout errors, it was a stuck task, and the problem is fixed.

4. If it still times out after the restart, test the network from CloudShell (VPC environment, in the Esri subnets):

bash
nc -zv -w 5 <RDS-endpoint-from-step-1> 5432
curl -sS -m 10 -o /dev/null -w "%{http_code}\n" https://login.microsoftonline.com/15f3c881-6b03-4ff6-8559-77bf5177818f/discovery/v2.0/keys
Result	Meaning
nc succeeded and curl prints 200	The network is fine, so the problem is inside the app (send me the new logs)
nc timed out	The path to RDS is blocked. Check the security groups (commands below)
curl timed out	Outbound internet through AEP's Transit Gateway/firewall is blocked. Ask AEP's network team whether anything changed since yesterday evening

If nc to RDS times out, check the security groups haven't changed:

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[].VpcSecurityGroups[].VpcSecurityGroupId" --output text
aws ec2 describe-security-groups --region us-east-2 --group-ids <sg-id-from-above> --query "SecurityGroups[].IpPermissions[].[FromPort,UserIdGroupPairs[].GroupId,IpRanges[].CidrIp]" --output json

Port 5432 should allow the ECS b
