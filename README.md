C:\Users\s409387>aws secretsmanager put-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --secret-string file://backend-secrets.json
{
    "ARN": "arn:aws:secretsmanager:us-east-2:387340471575:secret:aep-demo-aries-backend-secrets-YsKZkD",
    "Name": "aep-demo-aries-backend-secrets",
    "VersionId": "60fc060c-2af6-4624-a264-8c9f48aec9c2",
    "VersionStages": [
        "AWSCURRENT"
    ]
}


C:\Users\s409387>aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.serviceName" --output text
aep-demo-aries-backend


C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount]" --output text
0       1


C:\Users\s409387>aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 10m

C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount]" --output text
0       1


C:\Users\s409387>
