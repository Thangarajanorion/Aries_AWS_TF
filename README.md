h your login)

Sign in first:

cmd
aws sso login --profile aep-aries

Claude Sonnet 4.6:

cmd
aws bedrock-runtime converse --region us-east-2 --profile aep-aries --model-id us.anthropic.claude-sonnet-4-6 --messages "[{\"role\":\"user\",\"content\":[{\"text\":\"Reply with the single word OK.\"}]}]" --query "output.message.content[0].text" --output text

Expected: OK.

Titan Embeddings V2:

cmd
aws bedrock-runtime invoke-model --region us-east-2 --profile aep-aries --model-id amazon.titan-embed-text-v2:0 --body "{\"inputText\":\"hello ARIES\"}" --cli-binary-format raw-in-base64-out titan.json
cmd
findstr /c:"embedding" titan.json >nul && echo Titan OK

Expecte
