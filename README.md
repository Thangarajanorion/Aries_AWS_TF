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



cat > aoss.py <<'EOF'
import sys, hashlib, urllib.request, urllib.error, boto3
from botocore.auth import SigV4Auth
from botocore.awsrequest import AWSRequest
method, url = sys.argv[1], sys.argv[2]
body = open(sys.argv[3], "rb").read() if len(sys.argv) > 3 else b""
headers = {"Content-Type": "application/json",
           "x-amz-content-sha256": hashlib.sha256(body).hexdigest()}
req = AWSRequest(method=method, url=url, data=body, headers=headers)
SigV4Auth(boto3.Session().get_credentials(), "aoss", "us-east-2").add_auth(req)
r = urllib.request.Request(url, data=body or None, headers=dict(req.headers), method=method)
try:
    print(urllib.request.urlopen(r, timeout=20).read().decode())
except urllib.error.HTTPError as e:
    print(e.code, e.read().decode())
EOF
EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com
python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"
