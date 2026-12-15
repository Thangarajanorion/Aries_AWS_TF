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

python3 -c 'import json; print(json.dumps({"id":"test-1","text":"connectivity test","embedding":[0.01]*1024}))' > doc.json

python3 aoss.py PUT  "$EP/aries-ops-knowledge-idx/_doc/test-1" doc.json
python3 aoss.py POST "$EP/aries-ops-knowledge-idx/_doc" doc.json


Actions → Create VPC environment, VPC vpc-0bee26f8fe1b724b8, subnet subnet-0ead5c457a155d8c1, security group sg-0f89944db9f3b678d.
