aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m --format short --filter-pattern "?bedrock ?Bedrock ?llm ?LLM ?provider ?Provider ?Converse ?botocore"


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 1m --follow --format short --filter-pattern "?bedrock ?Bedrock ?llm ?LLM ?provider ?Provider ?Converse ?botocore"
