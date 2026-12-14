ey in PowerShell (works without Python):

powershell
$b = New-Object byte[] 32; [Security.Cryptography.RandomNumberGenerator]::Create().GetBytes($b); [Convert]::ToBase64String($b).Replace('+','-').Replace('/','_')

The result is 44 characters and ends with =. Copy all of it. Keep it private and don't paste it in chats or emails.

Restart the backend after you update the secret (cmd):

cmd
aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text
3. Azure leftovers: not needed on AWS

T
