pip3 install awscurl
which awscurl


EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com

# Quick access test first:
awscurl --service aoss --region us-east-2 "$EP/aep-demo-aries-kb-idx/_count"


awscurl --service aoss --region us-east-2 -X PUT "$EP/aries-ops-knowledge-idx" \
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
