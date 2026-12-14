cd C:\terraform\aries-terraform-aep-pgsql\modules
findstr /s /n /i "aoss" *.tf


aws opensearchserverless get-access-policy --region us-east-2 --name aep-demo-aries-data --type data --query "accessPolicyDetail.policy" --output json
