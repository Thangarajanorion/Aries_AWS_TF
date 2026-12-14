aws logs describe-log-groups --region us-east-2 --log-group-name-pattern aries --query "logGroups[].logGroupName" --output table

aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --follow --format short

aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m --format short --filter-pattern "?ERROR ?Error ?Exception ?bedrock ?Bedrock ?llm ?provider ?Converse"
