setting, so a missing key makes the task fail the same way. Keys ARIES doesn't use at AEP can be empty strings (""). Here's the template (create it in Citrix with notepad backend-secrets.json):

json
{
  "DB_URL": "postgresql://dbadmin:<PASSWORD>@<RDS-ENDPOINT>:5432/appdb",
  "DB_URL_ASYNC": "postgresql+asyncpg://dbadmin:<PASSWORD>@<RDS-ENDPOINT>:5432/appdb",
  "AZURE_HOST_CLIENT_SECRET": "<Entra client secret from AEP>",
  "WEBHOOK_PASSWORD": "<choose a strong value>",
  "WEBHOOK_TOKEN": "<choose a strong value>",
  "ENCRYPTION_SECRET_KEY": "<format from the dev team>",
  "SERVICENOW_PASSWORD": "<from AEP, if ServiceNow is used>",
  "AZURE_DATA_CLIENT_SECRET": "",
  "EASYVISTA_PASSWORD": "",
  "EASYVISTA_WEBHOOK_PASSWORD": "",
  "AZURE_STORAGE_ACCOUNT_KEY_OPS": "",
  "AZURE_STORAGE_ACCOUNT_KEY_KB": "",
  "AZURE_SEARCH_KEY_OPS": "",
  "AZURE_OPENAI_API_KEY": "",
  "APPINSIGHTS_INSTRUMENTATION_KEY": "",
  "AZURE_DEVOPS_PAT": "",
  "DEVOPS_ENCRYPTION_KEY": "",
  "AWS_BILLING_ACCESS_KEY": "",
  "AWS_BILLING_SECRET_KEY": "",
  "AZURE_STORAGE_ACCOUNT_KEY_FINOPS": "",
  "DEPLOYMENT_STORAGE_ACCOUNT_KEY": "",
  "DEPLOYMENT_SEARCH_API_KEY": "",
  "ELASTIC_API_KEY": "",
  "COMET_DB_PASSWORD": ""
}

Get the database values:

cmd
aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text
aws secretsmanager get-secret-value --region us-east-2 --secret-id <SecretArn from above> --query SecretString --output text

The second command shows {"username":"dbadmin","password":"…"}. If the password contains special characters, URL-encode them in the two DB_URL lines (for example # → %23, % → %25, : → %3A, ? → %3F, & → %26). Close the window afterwards, since the password stays visible on screen.

Upload, then delete the local file:

cmd
aws secretsmanager put-secret-value --region us-east-2 --secret-id aep-demo-aries-backend-secrets --secret-string file://backend-secrets.json
del backend-secrets.json
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.serviceName" --output text

One risk to raise
