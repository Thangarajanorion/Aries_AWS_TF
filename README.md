python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?ingest ?Ingest ?index ?mapping ?ERROR ?WARNING"
