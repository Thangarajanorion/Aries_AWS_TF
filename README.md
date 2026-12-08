guru [ ~ ]$ SCOPEID=$(az ad app show --id $APPID --query "api.oauth2PermissionScopes[?value=='User.Read'].id | [0]" -o tsv)

guru [ ~ ]$ az ad app permission add --id $APPID --api $APPID --api-permissions $SCOPEID=Scope

Invoking `az ad app permission grant --id 833e92de-cf9b-49b5-a847-f639e2bcc6a3 --api 833e92de-cf9b-49b5-a847-f639e2bcc6a3` is needed to make the change effective

guru [ ~ ]$ az ad app permission admin-consent --id $APPID

A Cloud Shell credential problem occurred. When you report the issue with the error below, please mention the hostname 'SandboxHost-639323379670254128'

Audience 74658136-14ec-4630-ad9b-26e160ff0fc6 is not a supported MSI token audience.

Run the command below to authenticate interactively; additional arguments may be added as needed:

az logout

az login --scope "74658136-14ec-4630-ad9b-26e160ff0fc6/.default"

guru [ ~ ]$
 
