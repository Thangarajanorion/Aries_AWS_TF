$ python3 -c 'import json; print(json.dumps({"id":"test-1","text":"connectivity test","embedding":[0.01]*1024}))' > doc.json
~ $ python3 aoss.py PUT  "$EP/aries-ops-knowledge-idx/_doc/test-1" doc.json
400 {"error":{"root_cause":[{"type":"illegal_argument_exception","reason":"Document ID is not supported in create/index operation request"}],"type":"illegal_argument_exception","reason":"Document ID is not supported in create/index operation request"},"status":400}
