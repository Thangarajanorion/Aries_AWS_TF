aws logs tail /aws/vendedlogs/OpenSearchIngestion/aep-demo-aries --region us-east-2 --since 24h --format short


aws cloudwatch list-metrics --region us-east-2 --namespace AWS/OSIS --dimensions Name=PipelineName,Value=aep-demo-aries-knowledge --query "Metrics[].MetricName" --output table


aws cloudwatch get-metric-statistics --region us-east-2 --namespace AWS/OSIS --metric-name "<exact name from the list>" --dimensions Name=PipelineName,Value=aep-demo-aries-knowledge --start-time 2026-12-21T16:00:00Z --end-time 2026-12-22T12:00:00Z --period 86400 --statistics Sum --output table
