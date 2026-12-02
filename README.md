When I log in through AWS SSO, I get the AWS_Sandbox_Developers permission set in account 387340471575. The role shows as:
arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com

It's the only role available to my ID in this account.

To double-check before sending (in case it has changed):

cmd
aws sts get-caller-identity --profile aep-aries

set ROLE=AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194
aws iam list-attached-role-policies --role-name %ROLE% --profile aep-aries --output table
aws iam list-role-policies --role-name %ROLE% --profile aep-aries --output table
aws iam get-role --role-name %ROLE% --profile aep-aries --query "Role.PermissionsBoundary" --output table
