aws s3 ls --region us-east-2 | findstr aries

aws s3 ls s3://aep-demo-aries-incidents-bucket/ --region us-east-2

cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "incidents_prefix" *.tf *.tfvars
