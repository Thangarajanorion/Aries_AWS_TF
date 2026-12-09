C:\Users\s409387>aws secretsmanager rotate-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --rotation-rules AutomaticallyAfterDays=365 --no-rotate-immediately
{
    "ARN": "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY",
    "Name": "rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d",
    "VersionId": "15237e28-b435-4c01-8920-1e3b30225fa9"
}


C:\Users\s409387>aws secretsmanager describe-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --query "[RotationRules.AutomaticallyAfterDays,NextRotationDate]" --output text
365     2027-12-10T05:29:59+05:30


C:\Users\s409387>
