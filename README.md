$c = aws secretsmanager get-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query SecretString --output text | ConvertFrom-Json
"Length: $($c.ENCRYPTION_SECRET_KEY.Length)  Changed: $(aws secretsmanager describe-secret --region us-east-2 --secret-id aep-demo-aries-backend-secrets --query LastChangedDate --output text)"


aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text
