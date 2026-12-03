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
 
EOF print(e.code, e.read().decode())timeout=30).read().decode())dict(req.headers), method="PUT")pplication/json"})

~ $
 
