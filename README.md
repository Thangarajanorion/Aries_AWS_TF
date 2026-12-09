aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 10m --format short | findstr /i "ERROR Timeout"
