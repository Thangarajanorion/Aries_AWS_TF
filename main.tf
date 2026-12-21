terraform apply cost.tfplan


aws s3api get-bucket-policy --bucket aep-demo-aries-cost-export --query Policy --output text
aws s3api get-bucket-tagging --bucket aep-demo-aries-cost-export --query "TagSet[].[Key,Value]" --output table
