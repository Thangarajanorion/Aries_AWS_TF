load it:

cmd
aws secretsmanager put-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --secret-string file://backend-secrets.json

Success prints JSON with "VersionId" and "AWSCURRENT". If you get "invalid character" or a JSON error, the file has a quote or comma problem. Send me the error text, but not the file.

3. Delete the file:

cmd
del backend-secrets.json

4. Restart the backend:

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

5. After about 5 minutes, check the logs:

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short | findstr /i "migration startup Uvicorn ERROR"

Expected: th
