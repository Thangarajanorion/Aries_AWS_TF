:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -s -o NUL -m 10 -w "%{http_code}" https://api.ecr.us-east-2.amazonaws.com/
404
C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -s -o NUL -m 10 -w "%{http_code}" https://api.ecr.us-east-2.amazonaws.com/

C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -s -o NUL -m 10 -w "%{http_code}" https://api.ecr.us-east-2.amazonaws.com/

C:\terraform\aries-terraform-aep-pgsql\environments\dev>for %h in (api.ecr.us-east-2.amazonaws.com 387340471575.dkr.ecr.us-east-2.amazonaws.com secretsmanager.us-east-2.amazonaws.com kms.us-east-2.amazonaws.com sts.us-east-2.amazonaws.com logs.us-east-2.amazonaws.com bedrock-runtime.us-east-2.amazonaws.com bedrock-agent-runtime.us-east-2.amazonaws.com bedrock-agentcore.us-east-2.amazonaws.com login.microsoftonline.com graph.microsoft.com) do @curl -s -o NUL -m 10 -w "%{http_code} %h\n" https://%h/
404 api.ecr.us-east-2.amazonaws.com
401 387340471575.dkr.ecr.us-east-2.amazonaws.com
404 secretsmanager.us-east-2.amazonaws.com
404 kms.us-east-2.amazonaws.com
302 sts.us-east-2.amazonaws.com
404 logs.us-east-2.amazonaws.com
404 bedrock-runtime.us-east-2.amazonaws.com
403 bedrock-agent-runtime.us-east-2.amazonaws.com
404 bedrock-agentcore.us-east-2.amazonaws.com
302 login.microsoftonline.com
301 graph.microsoft.com

C:\terraform\aries-terraform-aep-pgsql\environments\dev>curl -v -m 10 https://bedrock-runtime.us-east-2.amazonaws.com/ 2>&1 | findstr /i "issuer"

C:\terraform\aries-terraform
