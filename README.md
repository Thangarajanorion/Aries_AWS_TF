the quotes):

cmd
aws secretsmanager get-secret-value --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --query SecretString --output text

It shows {"username":"dbadmin","password":"…"}. Don't paste the password here or anywhere else.

Then, in backend-secrets.json (Notepad), the two database lines become:

json
"DB_URL": "postgresql://dbadmin:<PASSWORD>@aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com:5432/appdb",
"DB_URL_ASYNC": "postgresql+asyncpg://dbadmin:<PASSWORD>@aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com:5432/appdb",

Replace


upload, delete the file, and restart the backend:

cmd
aws secretsmanager put-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --secret-string file://backend-secrets.json
cmd
del backend-secrets.json
cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.serviceName" --output text

Then clear the screen (cls), since the password is visible in the window.

After 2–3 minutes, check:

cmd
aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount]" --output text
cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 10m

The logs now show what the backend does at start-up. Send me any error lines (without password
