In the CloudShell VPC environment (VPC vpc-0bee26f8fe1b724b8, an ARIES subnet, security group sg-0f89944db9f3b678d). Your role is in the collection's data access policy.



pip3 install --user awscurl >/dev/null 2>&1
EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com

~/.local/bin/awscurl --service aoss --region us-east-2 -X PUT "$EP/aries-ops-knowledge-idx" \
  -H "Content-Type: application/json" -d '{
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
}'
