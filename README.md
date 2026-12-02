Test-NetConnection api.ecr.us-east-2.amazonaws.com -Port 443 

$hosts = "api.ecr.us-east-2.amazonaws.com","secretsmanager.us-east-2.amazonaws.com","kms.us-east-2.amazonaws.com","sts.us-east-2.amazonaws.com","logs.us-east-2.amazonaws.com","bedrock-runtime.us-east-2.amazonaws.com","bedrock-agent-runtime.us-east-2.amazonaws.com","bedrock-agentcore.us-east-2.amazonaws.com","login.microsoftonline.com","graph.microsoft.com"
foreach ($h in $hosts) { $r = Test-NetConnection $h -Port 443 -WarningAction SilentlyContinue; "{0,-50} {1}" -f $h, $(if ($r.TcpTestSucceeded) {"OK"} else {"BLOCKED"}) }


curl -v -m 10 https://bedrock-runtime.us-east-2.amazonaws.com/ 2>&1 | findstr /i "issuer subject HTTP/"
