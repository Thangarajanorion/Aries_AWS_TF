aws s3 ls s3://aep-demo-aries-cost-export/ --recursive --summarize

aws bcm-data-exports get-export --region us-east-1 --export-arn $(aws bcm-data-exports list-exports --region us-east-1 --query "Exports[?ExportName=='aries-cost-usage-export'].ExportArn" --output text) --query "Export.DestinationConfigurations.S3Destination.[S3Bucket,S3Prefix,S3OutputConfigurations.Format]" --output text


curl -v -m 10 https://zwf74280.live.dynatrace.com 2>&1 | head -3


C:\terraform\aries-terraform-aep-pgsql>aws s3 ls s3://aep-demo-aries-cost-export/ --recursive --summarize
2026-12-22 16:59:23          4 aws-programmatic-access-test-object
2026-12-22 17:11:20    4835014 report/aries-cost-usage-export/data/billing_period=2026-12/aries-cost-usage-export-00001.snappy.parquet
2026-12-22 17:11:21       3893 report/aries-cost-usage-export/metadata/billing_period=2026-12/aries-cost-usage-export-Manifest-FOCUS.json
2026-12-22 17:11:21       2434 report/aries-cost-usage-export/metadata/billing_period=2026-12/aries-cost-usage-export-Manifest.json

Total Objects: 4
   Total Size: 4841345

C:\terraform\aries-terraform-aep
