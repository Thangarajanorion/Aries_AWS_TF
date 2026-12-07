. Run each of these separately (press Enter after each line):

cmd
set AWS_PROFILE=aep-aries
cmd
aws sts get-caller-identity

The second must show …AWS_Sandbox_Developers…/s409387@corp.aepsc.com. (If it says expired: aws sso login --profile aep-aries.)

Then:

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text

Tip for pasting in Citrix: p
