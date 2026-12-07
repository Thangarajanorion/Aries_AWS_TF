set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
aws sts get-caller-identity


tarting with aws.

Now run, one at a time:

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text

It prints two values: the database endpoint (aep-demo-aries-….rds.amazonaws.com) and the secret ARN (arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-…). Then:

cmd
aws secretsmanager get-secret-value --region us-east-2 --secret-id "PASTE-THE-SECRET-ARN-HERE" --query SecretString --output text

(Keep the
