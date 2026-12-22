aws logs tail /aws/vendedlogs/OpenSearchIngestion/aep-demo-aries --region us-east-2 --since 10m --format short


aws ssm get-parameters-by-path --region us-east-2 --path /aep-demo-aries/osi-scheduler --recursive --query "Parameters[].[Name,Value]" --output table


aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-knowledge --query "Pipeline.Status" --output text
aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-incidents --query "Pipeline.Status" --output text
