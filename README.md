Test the models (1 minute)

Claude Sonnet 4.6:

bash
aws bedrock-runtime converse --region us-east-2 --model-id us.anthropic.claude-sonnet-4-6 --messages '[{"role":"user","content":[{"text":"Reply with the single word OK."}]}]' --query "output.message.content[0].text" --output text

Titan Embeddings V2 (this decides whether the knowledge base can be created today):

bash
aws bedrock-runtime invoke-model --region us-east-2 --model-id amazon.titan-embed-text-v2:0 --body '{"inputText":"hello ARIES"}' --cli-binary-format raw-in-base64-out titan.json && python3 -c "import json; print('Embedding dimension:', len(json.load(open('titan.json'))['embedding']))"
Embe
