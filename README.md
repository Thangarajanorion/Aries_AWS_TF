ing (they take seconds):

cmd
terraform show -no-color aep.tfplan > plan.txt
findstr /c:"aws_db_instance" /c:"aws_rds_cluster" /c:"aws_route53_record" plan.txt
aws_db_instance ✅ and aws_route53_record ✅ should appear
aws_rds_cluster should not appear

Then apply:

cmd
aws sso login --profile aep-aries
terraform apply aep.tfplan
