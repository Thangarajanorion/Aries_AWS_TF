~ $ cat > create_index.py <<'EOF'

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

~ $ rm -f create_index.py

~ $ cat > create_index.py <<'EOF' import json, boto3, urllib.request, urllib.error from botocore.auth import SigV4Auth from botocore.awsrequest import AWSRequest url = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com/aep-demo-aries-kb-idx" vec = {"type": "knn_vector", "dimension": 1024, "method": {"name": "hnsw", "engine": "faiss", "space_type": "l2", "parameters": {}}} body = json.dumps({"settings": {"index": {"knn": True, "knn.algo_param.ef_search": 512, "number_of_shards": 2, "number_of_replicas": 0}}, "mappings": {"properties": {"embedding": vec, "text": {"type": "text"}, "metadata": {"type": "text"}}}}) req = AWSRequest(method="PUT", url=url, data=body, headers={"Content-Type": "application/json"}) SigV4Auth(boto3.Session().get_credentials(), "aoss", "us-east-2").add_auth(req) r = urllib.request.Request(url, data=body.encode(), headers=dict(req.headers), method="PUT") try: print(urllib.request.urlopen(r, timeout=30).read().decode()) except urllib.error.HTTPError as e: print(e.code, e.read().decode()) EOF
> ^C

~ $ python3 -m py_compile create_index.py && echo "Script OK"

[Errno 2] No such file or directory: 'create_index.py'~ $ 

~ $ 

~ $ python3 -m py_compile create_index.py && echo "Script OK"

[Errno 2] No such file or directory: 'create_index.py'~ $
 
