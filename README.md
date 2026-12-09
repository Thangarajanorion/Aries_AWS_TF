409387>aws rds describe-db-instances --region us-east-2 --db-instance-identifier aep-demo-aries-db --query "DBInstances[].MasterUserSecret.SecretArn" --output text
arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY


C:\Users\s409387>aws secretsmanager describe-secret --region us-east-2 --secret-id arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY --query "[LastRotatedDate,NextRotationDate]" --output text
2026-12-08T17:39:51.410000+05:30        2026-12-16T05:29:59+05:30


C:\Users\s409387>



