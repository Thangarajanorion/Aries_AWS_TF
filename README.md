aws osis list-pipelines --query "Pipelines[].[PipelineName,Status]" --output table --profile aep-aries --region us-east-2
aws bedrock-agent list-knowledge-bases --profile aep-aries --region us-east-2

