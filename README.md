aws osis list-pipelines --query "Pipelines[].[PipelineName,Status]" --output table

aws osis get-pipeline --pipeline-name aep-demo-aries-knowledge --query "Pipeline.[Status,StatusReason.Description]" --output text


aws logs tail /aws/vendedlogs/OpenSearchIngestion/aep-demo-aries --region us-east-2 --since 15m --format short

aws logs tail /aws/lambda/aep-demo-aries-kb-embed --region us-east-2 --since 15m --format short


python3 aoss.py GET "$EP/aries-ops-knowledge-idx/_count"


aws osis stop-pipeline --pipeline-name aep-demo-aries-knowledge
aws osis stop-pipeline --pipeline-name aep-demo-aries-incidents
