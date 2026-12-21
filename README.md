cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "aws_osis_pipeline osi_pipeline kb-embed kb_embed" *.tf *.tfvars


aws lambda get-function-configuration --function-name myproject-dev-v2-kb-embed --query "Environment.Variables" --output json
$url = aws lambda get-function --function-name myproject-dev-v2-kb-embed --query "Code.Location" --output text
Invoke-WebRequest -Uri $url -OutFile kb-embed.zip
Expand-Archive kb-embed.zip -DestinationPath kb-embed -Force
Get-Content kb-embed\lambda_function.py
