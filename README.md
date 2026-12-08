echo $OBJID $SCOPEID


APPID=833e92de-cf9b-49b5-a847-f639e2bcc6a3

OBJID=$(az ad app show --id $APPID --query id -o tsv)

SCOPEID=$(uuidgen)


az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body '{"api":{"requestedAccessTokenVersion":2,"oauth2PermissionScopes":[{"id":"'"$SCOPEID"'","value":"User.Read","type":"User","isEnabled":true,"adminConsentDisplayName":"Access ARIES as the user","adminConsentDescription":"Allows ARIES to access its API on behalf of the signed-in user","userConsentDisplayName":"Access ARIES","userConsentDescription":"Allows ARIES to access its API on your behalf"}]}}'


az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body '{"spa":{"redirectUris":["https://aries.cloud.aep.com","https://aries.cloud.aep.com/"]}}'
