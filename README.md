aws logs filter-log-events --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time 1797195000000 --filter-pattern "\"ab86c73a-c5d4-403c-9ef4-1f5c274cea80\"" --query "events[].message" --output text


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 15m --format short --filter-pattern "?chunk ?embed ?Embed ?titan ?Titan ?InvokeModel ?AccessDenied ?bulk ?dimension ?vector ?failed"


cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform plan -var-file=aep.tfvars -target=module.iam
