C:\Users\s409387>C:\Users\s409387aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text

C:\Users\s409387>aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text

An error occurred (InvalidClientTokenId) when calling the DescribeDBInstances operation: The security token included in the request is invalid.

C:\Users\s409387>C:\Users\s409387>C:\Users\s409387aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text
Access is denied.

C:\Users\s409387>
C:\Users\s409387>C:\Users\s409387>aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text
'C:\Users\s409387' is not recognized as an internal or external command,
operable program or batch file.

C:\Users\s409387>
C:\Users\s409387>An error occur
C:\Users\s409387>aws secretsmanager get-secret-value --region us-east-2 --secret-id <SecretArn from above> --query SecretString --output text
The system cannot find the file specified.

C:\Users\s409387>set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform

C:\Users\s409387>set AWS_PROFILE=aep-aries aws sts get-caller-identity

C:\Users\s409387>aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text

aws: [ERROR]: The config profile (aep-aries aws sts get-caller-identity) could not be found

C:\Users\s409387>
