aws logs describe-log-groups --region us-east-2 --query "logGroups[?contains(logGroupName,'aries')].logGroupName" --output table

aws logs tail <backend-log-group> --region us-east-2 --since 10m --format short --filter-pattern "?timeout ?Timeout ?timed ?cost ?focus ?s3"
