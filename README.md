d goes to AEP. First, see which profiles exist on this computer:

cmd
aws configure list-profiles
An Orion profile is listed (for example orion-dev or default): use it in the command:
cmd
aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2 --no-verify-ssl --profile <that profile>

If you're asked to sign in, run aws sso login --profile <that profile> first.

Only aep-aries is listed: the Orion account was used from the other computer or session (S:\Users\EliasC). Run it there, or ask the Orion cloud team to do it.
2. The Terraform search

The backslash got lost again (modules*.tf). This version needs no backslash:

cmd
cd C:\terraform\aries-terraform-aep-pgsql\modules
findstr /s /n /i "s3:" *.tf

Send
