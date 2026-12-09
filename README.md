C:\Users\s409387>aws secretsmanager rotate-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --rotation-rules "{"AutomaticallyAfterDays":365}" --no-rotate-immediately

aws: [ERROR]: An error occurred (ParamValidation): Error parsing parameter '--rotation-rules': Invalid JSON: Expecting property name enclosed in double quotes: line 1 column 2 (char 1)
JSON received: {AutomaticallyAfterDays:365}

C:\Users\s409387>aws secretsmanager rotate-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --rotation-rules "{"AutomaticallyAfterDays":365}" --no-rotate-immediately"

aws: [ERROR]: An error occurred (ParamValidation): Error parsing parameter '--rotation-rules': Invalid JSON: Expecting property name enclosed in double quotes: line 1 column 2 (char 1)
JSON received: {AutomaticallyAfterDays:365}

C:\Users\s409387>aws secretsmanager describe-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --query "[RotationRules.AutomaticallyAfterDays,NextRotationDate]" --output text
7       2026-12-16T05:29:59+05:30


C:\Users\s409387>
