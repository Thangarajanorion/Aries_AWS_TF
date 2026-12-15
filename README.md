aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?search ?Search ?ARX ?retriev ?bedrock ?ERROR ?WARNING"
