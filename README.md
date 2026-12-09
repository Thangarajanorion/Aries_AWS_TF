word. ⚠️ Don't paste this output anywhere.

cmd
aws secretsmanager get-secret-value --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --query SecretString --output text

2. Update your backend-secrets.json. Replace the old password in both DB_URL and DB_URL_ASYNC with the new one, URL-encoded (use the table from my previous message). The format stays as before:

postgresql://dbadmin:<ENCODED-PASSWORD>@aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com:5432/appdb

For DB_URL_ASYNC, keep its existing prefix (for example postgresql+asyncpg://) and add ?ssl=require at the end if it isn't there already.

3. Upload it with the same command as last time:

cmd
aws secretsmanager put-secret-value --region us-east-2 --secret-id <backend-secret-name> --secret-string file://backend-secrets.json

Then delete backend-secrets.json.

4. Restart the backend and check:

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

After about 5 minutes:

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short | findstr /i "migration startup Uvicorn ERROR"

URL-encode the password if it has special characters:
Character	Encoded
@	%40
:	%3A
/	%2F
#	%23
?	%3F
%	%25
&	%26
=	%3D
+	%2B
$	%24
!	%21
*	%2A
[ / ]	%5B / %5D

Temporary (with AEP security's OK): rotate every 90 days instead:
cmd
aws secretsmanager rotate-secret --region us-east-2 --secret-id "arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY" --rotation-rules "{\"AutomaticallyAfterDays\":90}" --no-rotate-immediately
Permanent (dev team): ARIES reads the DB password from the RDS secret at runtime, so rotation never b

@aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com:5432/appdb"?ssl=require,

C:\Users\s409387>aws secretsmanager put-secret-value --region us-east-2 --secret-id --secret-string file://backend-secrets.json

aws: [ERROR]: An error occurred (ParamValidation): argument --secret-id: expected one argument

usage: aws [options] <command> <subcommand> [<subcommand> ...] [parameters]
To see help text, you can run:

  aws help
  aws <command> help
  aws <command> <subcommand> help


C:\Users\s409387>aws secretsmanager put-secret-value --region us-east-2 --secret-id --secret-string file://backend-secrets.json

aws: [ERROR]: An error occurred (ParamValidation): argument --secret-id: expected one argument

usage: aws [options] <command> <subcommand> [<subcommand> ...] [parameters]
To see help text, you can run:


