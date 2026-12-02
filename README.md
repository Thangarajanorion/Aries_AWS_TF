nslookup secretsmanager.us-east-2.amazonaws.com

nc -zv -w 5 api.ecr.us-east-2.amazonaws.com 443

openssl s_client -connect bedrock-runtime.us-east-2.amazonaws.com:443 -servername bedrock-runtime.us-east-2.amazonaws.com </dev/null 2>/dev/null | grep -E "subject=|issuer=|Verify return code"
