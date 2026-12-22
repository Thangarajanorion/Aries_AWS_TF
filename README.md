$end = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); $start = $end - 3600
$q = aws logs start-query --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time $start --end-time $end --query-string "fields @timestamp, @message | filter @message like /ERROR/ | stats count() by bin(10m)" --query queryId --output text
Start-Sleep 5; aws logs get-query-results --region us-east-2 --query-id $q --output table


aws logs tail /aws/lambda/aep-demo-aries-kb-embed --region us-east-2 --since 24h --format short
aws osis list-pipelines --region us-east-2 --query "Pipelines[].[PipelineName,Status]" --output table
