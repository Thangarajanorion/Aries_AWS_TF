aws logs describe-log-groups --region us-east-2 --query "logGroups[].[logGroupName,retentionInDays]" --output table


aws iam get-role-policy --role-name aep-demo-aries-ecs-backend-task-role --policy-name aep-demo-aries-backend-cloudwatch-read --query "PolicyDocument.Statement[].Sid" --output table


for /f %i in ('powershell -command "[int][double]::Parse((Get-Date -UFormat %%s))"') do set NOW=%i
set /a START=%NOW%-3600
aws logs start-query --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time %START% --end-time %NOW% --query-string "fields @timestamp, @message | filter @message like /ERROR|WARNING/ | stats count() by bin(10m)" --query queryId --output text


aws logs get-query-results --region us-east-2 --query-id <query ID> --output table


aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 2h --format short --filter-pattern "?cw_ ?xray_ ?dynatrace_ ?AccessDenied"
