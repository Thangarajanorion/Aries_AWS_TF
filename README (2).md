cat > create_index.py <<'EOF'
import json, boto3, urllib.request
from botocore.auth import SigV4Auth
from botocore.awsrequest import AWSRequest

endpoint = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
index = "aep-demo-aries-kb-idx"
body = {
  "settings": {"index": {"knn": True, "knn.algo_param.ef_search": 512, "number_of_shards": 2, "number_of_replicas": 0}},
  "mappings": {"properties": {
    "embedding": {"type": "knn_vector", "dimension": 1024,
                  "method": {"name": "hnsw", "engine": "faiss", "space_type": "l2", "parameters": {}}},
    "text": {"type": "text"},
    "metadata": {"type": "text"}}}
}
data = json.dumps(body)
req = AWSRequest(method="PUT", url=f"{endpoint}/{index}", data=data, headers={"Content-Type": "application/json"})
SigV4Auth(boto3.Session().get_credentials(), "aoss", "us-east-2").add_auth(req)
r = urllib.request.Request(req.url, data=data.encode(), headers=dict(req.headers), method="PUT")
try:
    print(urllib.request.urlopen(r, timeout=30).read().decode())
except urllib.error.HTTPError as e:
    print(e.code, e.read().decode())
EOF
python3 create_index.py
