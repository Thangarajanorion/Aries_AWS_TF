guru [ ~ ]$ az ad app show --id $APPID --query "{uris:identifierUris, scopes:api.oauth2PermissionScopes[].value, tokenVersion:api.requestedAccessTokenVersion, spa:spa.redirectUris, roles:appRoles[].value}" -o json
{
  "roles": [
    "App.Admin",
    "App.Manager",
    "App.User"
  ],
  "scopes": [],
  "spa": [],
  "tokenVersion": 2,
  "uris": [
    "api://833e92de-cf9b-49b5-a847-f639e2bcc6a3"
  ]
}
guru [ ~ ]$ az ad app update --id $APPID --identifier-uris api://$APPID
guru [ ~ ]$ az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body '{"api":{"requestedAccessTokenVersion":2,"oauth2PermissionScopes":[{"id":"'"$SCOPEID"'","value":"User.Read","type":"User","isEnabled":true,"adminConsentDisplayName":"Access ARIES as the user","adminConsentDescription":"Allows ARIES to access its API on behalf of the signed-in user","userConsentDisplayName":"Access ARIES","userConsentDescription":"Allows ARIES to access its API on your behalf"}]}}'
guru [ ~ ]$ az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body '{"spa":{"redirectUris":["https://aries.cloud.aep.com","https://aries.cloud.aep.com/"]}}'
guru [ ~ ]$ az ad app show --id $APPID --query "{uris:identifierUris, scopes:api.oauth2PermissionScopes[].value, tokenVersion:api.requestedAccessTokenVersion, spa:spa.redirectUris, roles:appRoles[].value}" -o json
{
  "roles": [
    "App.Admin",
    "App.Manager",
    "App.User"
  ],
  "scopes": [
    "User.Read"
  ],
  "spa": [
    "https://aries.cloud.aep.com/",
    "https://aries.cloud.aep.com"
  ],
  "tokenVersion": 2,
  "uris": [
    "api://833e92de-cf9b-49b5-a847-f639e2bcc6a3"
  ]
}
guru [ ~ ]$
has context menu
