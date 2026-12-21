$ python3 aoss.py POST "$EP/aries-ops-knowledge-idx/_doc" doc.json

{"_index":"aries-ops-knowledge-idx","_id":"1%3A0%3AFlnumKIBamb6PSRyBhxN","_version":1,"result":"created","_shards":{"total":0,"successful":0,"failed":0},"_seq_no":0,"_primary_term":0}
 
$ python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"

{"count":0,"_shards":{"total":0,"successful":0,"skipped":0,"failed":0}}

~ $ python3 -c 'import json; print(json.dumps({"id":"test-1","text":"diagnosis test","embedding":[0.01]*1024}))' > doc.json

~ $ python3 aoss.py GET "$EP/aries-incidents-idx/_count"

{"count":0,"_shards":{"total":0,"successful":0,"skipped":0,"failed":0}}

~ $ python3 aoss.py PUT  "$EP/aries-ops-knowledge-idx/_doc/test-1" doc.json

400 {"error":{"root_cause":[{"type":"illegal_argument_exception","reason":"Document ID is not supported in create/index operation request"}],"type":"illegal_argument_exception","reason":"Document ID is not supported in create/index operation request"},"status":400}
 
