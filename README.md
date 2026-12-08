Step 1 — Check (read-only, safe to run)
bash
az account show --query tenantId -o tsv

This must print 15f3c881-6b03-4ff6-8559-77bf5177818f. If it shows anything else, run az login --tenant 15f3c881-6b03-4ff6-8559-77bf5177818f first.

bash
APPID=833e92de-cf9b-49b5-a847-f639e2bcc6a3
az ad app show --id $APPID --query "{name:displayName, uris:identifierUris, scopes:api.oauth2PermissionScopes[].value, tokenVersion:api.requestedAccessTokenVersion, spa:spa.redirectUris}" -o json
bash
az ad sp show --id $APPID --query "{name:displayName, assignmentRequired:appRoleAssignmentRequired}" -o json

How to read the results:

Result	Problem	Fix (Step 2)
az ad app show says not found	The app is registered in a different tenant	Recreate it in AEP's tenant (send me this result first)
uris is [] or not api://833e92de-…	App ID URI missing	2a
scopes is []	User.Read scope missing	2b
tokenVersion is null or 1	Wrong token version	2b (sets it to 2)
spa is missing either URL	Redirect URIs	2c
az ad sp show says not found	No enterprise app	2d

Send me the Step 1 output before running any fixes.

Step 2 — Fix (run only the parts Step 1 shows are needed)

2a. Set the Application ID URI

bash
az ad app update --id $APPID --identifier-uris api://$APPID

2b. Add the User.Read scope and set token version 2. Run this only if scopes was []; it would overwrite existing scopes.

bash
OBJID=$(az ad app show --id $APPID --query id -o tsv)
SCOPEID=$(uuidgen)
echo $SCOPEID
az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body "{\"api\":{\"requestedAccessTokenVersion\":2,\"oauth2PermissionScopes\":[{\"id\":\"$SCOPEID\",\"value\":\"User.Read\",\"type\":\"User\",\"isEnabled\":true,\"adminConsentDisplayName\":\"Access ARIES as the user\",\"adminConsentDescription\":\"Allows ARIES to access its API on behalf of the signed-in user\",\"userConsentDisplayName\":\"Access ARIES\",\"userConsentDescription\":\"Allows ARIES to access its API on your behalf\"}]}}"

2c. SPA redirect URIs

bash
az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body "{\"spa\":{\"redirectUris\":[\"https://aries.cloud.aep.com\",\"https://aries.cloud.aep.com/\"]}}"

$OBJID comes from 2b. If 2b was skipped, run the OBJID=... line first. This command sets the SPA list to exactly these two URLs, so if Step 1 showed any other SPA URLs, add them to the list before running it.

2d. Create the enterprise app (service principal)

bash
az ad sp create --id $APPID

2e. Add the app's own scope as a permission and grant admin consent. Run this after 2b or 2d.

bash
SCOPEID=$(az ad app show --id $APPID --query "api.oauth2PermissionScopes[?value=='User.Read'].id | [0]" -o tsv)
az ad app permission add --id $APPID --api $APPID --api-permissions $SCOPEID=Scope
az ad app permission admin-consent --id $APPID

2f. Check again. Rerun the two Step 1 commands. Expected:

uris: ["api://833e92de-cf9b-49b5-a847-f639e2bcc6a3"]
scopes: ["User.Read"]
tokenVersion: 2
spa: both URLs
az ad sp show returns the app

Permissions Guru needs:
