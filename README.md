aws osis list-pipelines --region us-east-2 --query "Pipelines[].[PipelineName,Status]" --output table
