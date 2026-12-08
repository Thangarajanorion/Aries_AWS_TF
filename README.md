Run these one at a time:

bash
SCOPEID=$(az ad app show --id $APPID --query "api.oauth2PermissionScopes[?value=='User.Read'].id | [0]" -o tsv)
bash
az ad app permission add --id $APPID --api $APPID --api-permissions $SCOPEID=Scope
bash
az ad app permission admin-consent --id $APPID

If the l
