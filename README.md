aws s3 ls s3://aep-demo-aries-cost-export/ --recursive --summarize

aws bcm-data-exports get-export --region us-east-1 --export-arn $(aws bcm-data-exports list-exports --region us-east-1 --query "Exports[?ExportName=='aries-cost-usage-export'].ExportArn" --output text) --query "Export.DestinationConfigurations.S3Destination.[S3Bucket,S3Prefix,S3OutputConfigurations.Format]" --output text
