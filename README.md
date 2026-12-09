which avoids the problem completely:

cmd
aws secretsmanager rotate-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --rotation-rules AutomaticallyAfterDays=365 --no-rotate-immediately

Success prints a short JSON with the secret's ARN and Name.

Then check it:

cmd
aws secretsmanager describe-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --query "[RotationRules.AutomaticallyAfterDays,NextRotationDate]" --output text

Expec
