aws opensearchserverless batch-get-collection --region us-east-2 --names aep-demo-aries-kb --query "collectionDetails[].[name,type,status]" --output table

aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 7d --format short --filter-pattern "?\"Ingest:\""


python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"
python3 aoss.py GET "$EP/aries-incidents-idx/_count"


python3 -c 'import json; print(json.dumps({"id":"test-1","text":"diagnosis test","embedding":[0.01]*1024}))' > doc.json

# A. WITH an ID, the way ARIES writes:
python3 aoss.py PUT  "$EP/aries-ops-knowledge-idx/_doc/test-1" doc.json

# B. WITHOUT an ID:
python3 aoss.py POST "$EP/aries-ops-knowledge-idx/_doc" doc.json


python3 aoss.py DELETE "$EP/aries-ops-knowledge-idx/_doc/<the _id from B>"
