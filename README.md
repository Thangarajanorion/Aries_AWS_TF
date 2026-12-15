aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 10m --format short --filter-pattern "?Retrieve ?retriev ?knowledge ?degrad ?opensearch ?bedrock_kb ?ERROR"
