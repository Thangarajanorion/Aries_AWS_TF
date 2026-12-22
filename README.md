$end = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); $start = $end - 3600
$q = aws logs start-query --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time $start --end-time $end --query-string "fields @timestamp, @message | filter @message like /ERROR/ | stats count() by bin(10m)" --query queryId --output text
Start-Sleep 5; aws logs get-query-results --region us-east-2 --query-id $q --output table


aws logs tail /aws/lambda/aep-demo-aries-kb-embed --region us-east-2 --since 24h --format short
aws osis list-pipelines --region us-east-2 --query "Pipelines[].[PipelineName,Status]" --output table


PS C:\terraform> ^C
PS C:\terraform> ^C
PS C:\terraform> $end = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); $start = $end - 3600
PS C:\terraform> $q = aws logs start-query --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time $start --end-time $end --query-string "fields @timestamp, @message | filter @message like /ERROR/ | stats count() by bin(10m)" --query queryId --output text

An error occurred (UnrecognizedClientException) when calling the StartQuery operation: The security token included in the request is invalid.
PS C:\terraform> Start-Sleep 5; aws logs get-query-results --region us-east-2 --query-id $q --output table

usage: aws [options] <command> <subcommand> [<subcommand> ...] [parameters]
To see help text, you can run:

  aws help
  aws <command> help
  aws <command> <subcommand> help

aws.exe: error: argument --query-id: expected one argument

PS C:\terraform> $end = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds(); $start = $end - 3600
PS C:\terraform> $q = aws logs start-query --region us-east-2 --log-group-name /ecs/aep-demo-aries-backend --start-time $start --end-time $end --query-string "fields @timestamp, @message | filter @message like /ERROR/ | stats count() by bin(10m)" --query queryId --output text

An error occurred (UnrecognizedClientException) when calling the StartQuery operation: The security token included in the request is invalid.
PS C:\terraform> Start-Sleep 5; aws logs get-query-results --region us-east-2 --query-id $q --output table

usage: aws [options] <command> <subcommand> [<subcommand> ...] [parameters]
To see help text, you can run:

  aws help
  aws <command> help
  aws <command> <subcommand> help

aws.exe: error: argument --query-id: expected one argumentC:\terraform\aries-terraform-aep-pgsql\environments\dev>Start-Sleep 5; aws logs get-query-results --region us-east-2 --query-id $q --output tableaws logs tail /aws/lambda/aep-demo-aries-kb-embed --region us-east-2 --since 24h --format short

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws logs tail /aws/lambda/aep-demo-aries-kb-embed --region us-east-2 --since 24h --format short
2026-12-21T17:13:17 INIT_START Runtime Version: python:3.12.mainlinev2.v86      Runtime Version ARN: arn:aws:lambda:us-east-2::runtime:9d15a516fef11563a8c452bd8d3fe5a5a120b73013e74783e925235557467534
2026-12-21T17:13:17 INIT_START Runtime Version: python:3.12.mainlinev2.v86      Runtime Version ARN: arn:aws:lambda:us-east-2::runtime:9d15a516fef11563a8c452bd8d3fe5a5a120b73013e74783e925235557467534
2026-12-21T17:13:18 START RequestId: 1505fbfc-2a93-4d8b-b911-dc076c46a149 Version: $LATEST
2026-12-21T17:13:18 START RequestId: b06cf96e-57bf-4877-8de7-7a78e10a4f4d Version: $LATEST
2026-12-21T17:13:18 END RequestId: 1505fbfc-2a93-4d8b-b911-dc076c46a149
2026-12-21T17:13:18 REPORT RequestId: 1505fbfc-2a93-4d8b-b911-dc076c46a149      Duration: 294.72 ms     Billed Duration: 661 ms Memory Size: 512 MB     Max Memory Used: 87 MB  Init Duration: 365.82 ms
2026-12-21T17:13:18 END RequestId: b06cf96e-57bf-4877-8de7-7a78e10a4f4d
2026-12-21T17:13:18 REPORT RequestId: b06cf96e-57bf-4877-8de7-7a78e10a4f4d      Duration: 173.31 ms     Billed Duration: 638 ms Memory Size: 512 MB     Max Memory Used: 87 MB  Init Duration: 464.05 ms
2026-12-21T17:13:18 START RequestId: 0585150a-d04c-42bd-821d-505b4598e978 Version: $LATEST
2026-12-21T17:13:19 END RequestId: 0585150a-d04c-42bd-821d-505b4598e978
2026-12-21T17:13:19 REPORT RequestId: 0585150a-d04c-42bd-821d-505b4598e978      Duration: 511.10 ms     Billed Duration: 512 ms Memory Size: 512 MB     Max Memory Used: 88 MB

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws osis list-pipelines --region us-east-2 --query "Pipelines[].[PipelineName,Status]" --output table

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the ListPipelines operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: osis:ListPipelines on resource: arn:aws:osis:us-east-2:387340471575:pipeline/* because no identity-based policy allows the osis:ListPipelines action

C:\terraform\aries-terraform-aep-pgsql\environments\dev

PS C:\terraform>
