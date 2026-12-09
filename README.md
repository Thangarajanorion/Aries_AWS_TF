and both the timeouts and this error would follow.

1. Confirm the password rotated
cmd
aws rds describe-db-instances --region us-east-2 --db-instance-identifier aep-demo-aries-db --query "DBInstances[].MasterUserSecret.SecretArn" --output text
cmd
aws secretsmanager describe-secret --region us-east-2 --secret-id <ARN-from-above> --query "[LastRotatedDate,NextRotationDate]" --output text

If LastRotatedDate is yesterday or today, that's the cause.

2. Fix: put the new password in the backend secret (same steps as before)
Get the current password:
cmd
aws secretsmanager get-secret-value --region us-east-2 --secret-id <ARN-from-above> --query SecretString --output text

⚠️ Don't paste this output anywhere. It shows {"username":"dbadmin","password":"..."}.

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
Update DB_URL and DB_URL_ASYNC in your backend-secrets.json with the new encoded password, then upload it with the same put-secret-value command you used before. Delete the JSON file afterwards.
Restart the backend:
cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text

Tip: add ?ssl=require to the end of DB_URL_ASYNC (if it doesn't already have a ?). The driver then won't fall back to an unencrypted login, so if anything is still wrong, the log shows the real error (for example "password authentication failed") instead of the pg_hba one.

3. Stop this from happening every 7 days

This will break again at every rotation until it's fixed properly:

Proper fix (dev team): ARIES should read the password from the RDS-managed secret at runtime, instead of having it fixed inside DB_URL.
Temporary option: lengthen the rotation interval, for example to 90 days, with AEP's security approval:
cmd
aws secretsmanager rotate-secret --region us-east-2 --secret-id <ARN> --rotation-rules "{\"AutomaticallyAfterDays\":90}" --no-rotate-immediately

Send me the
