$ python3 -c "import boto3; print('boto3 OK', boto3.__version__)"

boto3 OK 1.43.108
 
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
python3 aoss.py GET "$EP/aep-demo-aries-kb-idx/_count"
 
$ python3 aoss.py GET "$EP/aep-demo-aries-kb-idx/_count"

{"count":9,"_shards":{"total":0,"successful":0,"skipped":0,"failed":0}}
 
cat > mapping.json <<'EOF'

{

  "settings": { "index": { "knn": true } },

  "mappings": {

    "dynamic_templates": [

      { "strings_as_text_and_keyword": {

          "match_mapping_type": "string",

          "mapping": { "type": "text", "fields": { "keyword": { "type": "keyword", "ignore_above": 512 } } } } }

    ],

    "properties": {

      "id":          { "type": "keyword" },

      "document_id": { "type": "keyword" },

      "source_key":  { "type": "keyword" },

      "file_name":   { "type": "keyword" },

      "embedding":   { "type": "knn_vector", "dimension": 1024,

                       "method": { "name": "hnsw", "engine": "faiss", "space_type": "l2" } }

    }

  }

}

EOF
 
create a file mapping.json
 
$ cat mapping.json

{

  "settings": { "index": { "knn": true } },

  "mappings": {

    "dynamic_templates": [

      { "strings_as_text_and_keyword": {

          "match_mapping_type": "string",

          "mapping": { "type": "text", "fields": { "keyword": { "type": "keyword", "ignore_above": 512 } } } } }

    ],

    "properties": {

      "id":          { "type": "keyword" },

      "document_id": { "type": "keyword" },

      "source_key":  { "type": "keyword" },

      "file_name":   { "type": "keyword" },

      "embedding":   { "type": "knn_vector", "dimension": 1024,

                       "method": { "name": "hnsw", "engine": "faiss", "space_type": "l2" } }

    }

  }

}
 
python3 aoss.py PUT "$EP/aries-ops-knowledge-idx" mapping.json

python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_mapping"

$ python3 aoss.py PUT "$EP/aries-ops-knowledge-idx" mapping.json
{"acknowledged":true,"shards_acknowledged":true,"index":"aries-ops-knowledge-idx"}
~ $ python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_mapping"
{"aries-ops-knowledge-idx":{"mappings":{"dynamic_templates":[{"strings_as_text_and_keyword":{"match_mapping_type":"string","mapping":{"fields":{"keyword":{"ignore_above":512,"type":"keyword"}},"type":"text"}}}],"properties":{"document_id":{"type":"keyword"},"embedding":{"type":"knn_vector","dimension":1024,"method":{"engine":"faiss","space_type":"l2","name":"hnsw","parameters":{}}},"file_name":{"type":"keyword"},"id":{"type":"keyword"},"source_key":{"type":"keyword"}}}}}

 
