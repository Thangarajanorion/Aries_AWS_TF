for %m in (opensearch.documentsSuccess.count opensearch.documentErrors.count opensearch.bulkRequestFailed.count opensearch.bulkBadRequestErrors.count opensearch.bulkRequestNotAllowedErrors.count aws_lambda_processor.recordsOut.count aws_lambda_processor.numberOfRequestsFailed.count) do @echo %m & @aws cloudwatch get-metric-statistics --region us-east-2 --namespace AWS/OSIS --metric-name knowledge-approved-pipeline.%m --dimensions Name=PipelineName,Value=aep-demo-aries-knowledge --start-time 2026-12-21T16:00:00Z --end-time 2026-12-22T12:00:00Z --period 86400 --statistics Sum --query "Datapoints[].Sum" --output text


"How do I fix error ARX-7319?"
