Find where the Orion values are
cmd
cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n "00d83faf-f4c5-4ae7-a8d9-ab95021bb824 17c29566-c09c-42c8-bfc8-6a041ba809b2" *.tf *.tfvars

It should list lines in modules\ecs\main.tf only (if another file appears, tell me).

2. Replace them (Notepad)
cmd
notepad modules\ecs\main.tf

Press Ctrl+H, and do Replace All twice:

#	Find what (Orion)	Replace with (AEP)	Changes
1	00d83faf-f4c5-4ae7-a8d9-ab95021bb824	833e92de-cf9b-49b5-a847-f639e2bcc6a3	Client ID: frontend REACT_APP_CLIENT_ID, backend AZURE_AUD and AZURE_HOST_CLIENT_ID
2	17c29566-c09c-42c8-bfc8-6a041ba809b2	15f3c881-6b03-4ff6-8559-77bf5177818f	Tenant: frontend REACT_APP_AUTHORITY, backend AZURE_HOST_TENANT_ID

Save (Ctrl+S), and run the findstr from step 1 again: it should now find nothing.

3. Check the Entra redirect URI matches exactly

The frontend sends users back to https://aries.cloud.aep.com (no slash), while the app registration has https://aries.cloud.aep.com/ (with a slash). Entra treats them as different, which causes error AADSTS50011. Ask Guru to add both under Authentication → Single-page application:

https://aries.cloud.aep.com
https://aries.cloud.aep.com/
4. Deploy the change
cmd
cd environments\dev
terraform plan -var-file=aep.tfvars -target=module.ecs -out=ecs.tfplan
terraform show -no-color ecs.tfplan | findstr /c:"must be replaced" /c:"will be updated" /c:"will be destroyed" /c:"will be created"

Expected, and this time "replaced" is normal: the two task definitions "must be replaced" (a changed task definition is always a new revision), and the two services "will be updated" (to use the new revision). Nothing else. Then:

cmd
terraform apply ecs.tfplan

ECS rolls out new tasks (2–5 minutes).

5. Test sign-in

Open https://aries.cloud.aep.com in a private window (Ctrl+Shift+N), and click Sign in. Check the Microsoft sign-in page's address bar:

Address contains	Meaning
login.microsoftonline.com/15f3c881-… and client_id=833e92de-…	✅ The new settings are used: sign in with the App.Admin test user
Still 17c29566 / 00d83faf	The frontend image has the Orion values built in: the dev team must rebuild the image with AEP's values
Error AADSTS50011	The redirect URI mismatch from step 3
Error AADSTS50105	The user isn't assigned to the app (Enterprise application → Users and groups)
Still for the dev team (not blocking the first test)
ADMIN_GROUP / ENGINEER_GROUP / PRACTITIONER_GROUP still hold Orion group IDs. AEP uses app roles (App.Admin…), so t
