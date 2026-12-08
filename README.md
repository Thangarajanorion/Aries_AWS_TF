15f3c881-6b03-4ff6-8559-77bf5177818f
uru [ ~ ]$ guru [ ~ ]$  guru [ ~ ]$ az ac... by Guru A Prasad
Guru A Prasad
8:57 PM
uru [ ~ ]$ guru [ ~ ]$ 
guru [ ~ ]$ az account show --query tenantId -o tsv
15f3c881-6b03-4ff6-8559-77bf5177818f
 
[Survey] Tell us what you think of Azure CLI. This survey should take about 2 minutes. Run 'az survey' to open in browser. Learn more at https://go.microsoft.com/fwlink/?linkid=2203309
 
guru [ ~ ]$ APPID=833e92de-cf9b-49b5-a847-f639e2bcc6a3
guru [ ~ ]$ az ad app show --id $APPID --query "{name:displayName, uris:identifierUris, scopes:api.oauth2PermissionScopes[].value, tokenVersion:api.requestedAccessTokenVersion, spa:spa.redirectUris}" -o json
{
  "name": "Aries User Authentication",
  "scopes": [],
  "spa": [],
  "tokenVersion": 2,
  "uris": []
}
has context menu
