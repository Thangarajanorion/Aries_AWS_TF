aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?reconcile ?Reconcile ?index ?embed ?chunk ?opensearch ?ERROR ?WARNING"
