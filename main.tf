aws s3 ls s3://aep-demo-aries-cost-export/ --recursive --region us-east-2

aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 3m --format short --filter-pattern "?cost ?Cost ?finops ?focus ?s3 ?S3 ?AccessDenied ?NoSuchKey ?NoSuchBucket"


echo test> octest.txt
aws s3 cp octest.txt s3://aep-demo-aries-cost-export/report/aries-cost-usage-export/data/octest.txt --region us-east-2

aws s3 rm s3://aep-demo-aries-cost-export/report/aries-cost-usage-export/data/octest.txt --region us-east-2



Billing and Cost Management → Data Exports → Create

Export type: Standard data export
Export name: aries-cost-usage-export
Data table: FOCUS 1.0 (with AWS columns)
Time granularity: Daily
Format: Parquet, overwrite existing data export files
S3 bucket: Select existing bucket → aep-demo-aries-cost-export
S3 path prefix: report
