az ad app update --id $APPID --identifier-uris api://$APPID


OBJID=$(az ad app show --id $APPID --query id -o tsv)


SCOPEID=$(uuidgen)

az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body "{\"api\":{\"requestedAccessTokenVersion\":2,\"oauth2PermissionScopes\":[{\"id\":\"$SCOPEID\",\"value\":\"User.Read\",\"type\":\"User\",\"isEnabled\":true,\"adminConsentDisplayName\":\"Access ARIES as the user\",\"adminConsentDescription\":\"Allows ARIES to access its API on behalf of the signed-in user\",\"userConsentDisplayName\":\"Access ARIES\",\"userConsentDescription\":\"Allows ARIES to access its API on your behalf\"}]}}"

az rest --method PATCH --uri "https://graph.microsoft.com/v1.0/applications/$OBJID" --headers "Content-Type=application/json" --body "{\"spa\":{\"redirectUris\":[\"https://aries.cloud.aep.com\",\"https://aries.cloud.aep.com/\"]}}"


az ad app permission add --id $APPID --api $APPID --api-permissions $SCOPEID=Scope



unrecognized arguments: ARIES as the user,adminConsentDescription:Allows ARIES to access its API on behalf of the signed-in user,userConsentDisplayName:Access ARIES,userConsentDescription:Allows ARIES to access its API on your behalf}]}}


az ad app permission admin-consent --id $APPID


az ad app show --id $APPID --query "{uris:identifierUris, scopes:api.oauth2PermissionScopes[].value, tokenVersion:api.requestedAccessTokenVersion, spa:spa.redirectUris, roles:appRoles[].value}" -o json

