$env:AWS_PROFILE = "aep-aries"
$s = aws secretsmanager get-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query SecretString --output text | ConvertFrom-Json
$k = $s.ENCRYPTION_SECRET_KEY
"Length: $($k.Length)  EndsWith=: $($k.EndsWith('='))  HasSpaces: $($k -match '\s')"
aws secretsmanager describe-secret --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query LastChangedDate --output text


aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text


PS C:\Windows\system32> $env:AWS_PROFILE = "aep-aries"
PS C:\Windows\system32> $s = aws secretsmanager get-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query SecretString --output text | ConvertFrom-Json
PS C:\Windows\system32> $k = $s.ENCRYPTION_SECRET_KEY
PS C:\Windows\system32> $k = $s.ENCRYPTION_SECRET_KEY
PS C:\Windows\system32> aws secretsmanager describe-secret --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query LastChangedDate --output text
2026-12-09T14:48:19.995000+05:30

PS C:\Windows\system32>


