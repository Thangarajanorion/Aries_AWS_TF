index now?

bash
python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"

2. Create a test document with a 1,024-number vector:

bash
python3 -c 'import json; print(json.dumps({"id":"test-1","text":"connectivity test","embedding":[0.01]*1024}))' > doc.json

3. Write it with a document ID (like ARIES does), then without one:

bash
python3 aoss.py PUT  "$EP/aries-ops-knowledge-idx/_doc/test-1" doc.json
python3 aoss.py POST "$EP/aries-ops-knowledge-idx/_doc" doc.json

How to rea
