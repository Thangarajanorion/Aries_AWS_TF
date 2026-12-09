CloudShell is needed:

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 10m --format short --log-stream-name-prefix backend/backend/de35acdf1b5744c9af19c146f5b2b6d3 | findstr /i "Timeout startup Uvicorn ERROR"

If the timeouts come back, you can check the network from your cmd window. These are read-only:

Network ACLs on the ARIES subnets:

cmd
aws ec2 describe-network-acls --region us-east-2 --filters Name=association.subnet-id,Values=subnet-0ead5c457a155d8c1,subnet-07c2722ae346deedc,subnet-00b91cc1c13e3e4f9 --query "NetworkAcls[].Entries[].[Egress,RuleNumber,Protocol,RuleAction,CidrBlock]" --output table

Expected: rules that allow all traffic (allow with 0.0.0.0/0). Any new deny rules would be a cause.

Route table:

cmd
aws ec2 describe-route-tables --region us-east-2 --route-table-ids rtb-0a6c50d12be3ba392 --query "RouteTables[].Routes[].[DestinationCidrBlock,TransitGatewayId,GatewayId,State]" --output table

Expected: 0.0.0.0/0 → a Transit Gateway (tgw-…) with state active. If it shows blackhole or is missing, that's the cause.

Recent changes (who changed what):

cmd
aws cloudtrail lookup-events --region us-east-2 --start-time 2026-12-08T15:00:00Z --lookup-attributes AttributeKey=ResourceName,AttributeValue=rtb-0a6c50d12be3ba392 --query "Events[].[EventTime,EventName,Username]" --output table

If you still n
