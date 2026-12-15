aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 45m --format short --filter-pattern "?approve ?Approve ?ingest ?Ingest ?pipeline ?osi ?OSI ?embed ?chunk"
