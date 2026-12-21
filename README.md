cd C:\terraform\aries-terraform-aep-pgsql
findstr /s /n /i "aws_osis_pipeline osi_pipeline kb-embed kb_embed" *.tf *.tfvars


aws lambda get-function-configuration --function-name myproject-dev-v2-kb-embed --query "Environment.Variables" --output json
$url = aws lambda get-function --function-name myproject-dev-v2-kb-embed --query "Code.Location" --output text
Invoke-WebRequest -Uri $url -OutFile kb-embed.zip
Expand-Archive kb-embed.zip -DestinationPath kb-embed -Force
Get-Content kb-embed\lambda_function.py


PS C:\terraform> aws lambda get-function-configuration --function-name myproject-dev-v2-kb-embed --query "Environment.Variables" --output json

An error occurred (UnrecognizedClientException) when calling the GetFunctionConfiguration operation: The security token included in the request is invalid.
PS C:\terraform> $url = aws lambda get-function --function-name myproject-dev-v2-kb-embed --query "Code.Location" --output text

An error occurred (UnrecognizedClientException) when calling the GetFunction operation: The security token included in the request is invalid.
PS C:\terraform> Invoke-WebRequest -Uri $url -OutFile kb-embed.zip
Invoke-WebRequest : Cannot validate argument on parameter 'Uri'. The argument is null or empty. Provide an argument
that is not null or empty, and then try the command again.
At line:1 char:24
+ Invoke-WebRequest -Uri $url -OutFile kb-embed.zip
+                        ~~~~
    + CategoryInfo          : InvalidData: (:) [Invoke-WebRequest], ParameterBindingValidationException
    + FullyQualifiedErrorId : ParameterArgumentValidationError,Microsoft.PowerShell.Commands.InvokeWebRequestCommand

PS C:\terraform> Expand-Archive kb-embed.zip -DestinationPath kb-embed -Force
Expand-Archive : The path 'kb-embed.zip' either does not exist or is not a valid file system path.
At line:1 char:1
+ Expand-Archive kb-embed.zip -DestinationPath kb-embed -Force
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidArgument: (kb-embed.zip:String) [Expand-Archive], InvalidOperationException
    + FullyQualifiedErrorId : ArchiveCmdletPathNotFound,Expand-Archive

PS C:\terraform> Get-Content kb-embed\lambda_function.py
Get-Content : Cannot find path 'C:\terraform\kb-embed\lambda_function.py' because it does not exist.
At line:1 char:1
+ Get-Content kb-embed\lambda_function.py
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (C:\terraform\kb-embed\lambda_function.py:String) [Get-Content], ItemNot
   FoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand

PS C:\terraform>C:\terraform\aries-terraform-aep-pgsql\environments\dev>cd C:\terraform\aries-terraform-aep-pgsql

C:\terraform\aries-terraform-aep-pgsql>findstr /s /n /i "aws_osis_pipeline osi_pipeline kb-embed kb_embed" *.tf *.tfvars
modules\iam\bedrock_agent_role.tf:82:resource "aws_iam_role_policy" "bedrock_kb_embedding_policy" {
modules\iam\bedrock_agent_role.tf:83:  name = "${var.name_prefix}-bedrock-kb-embed-policy"

C:\terraform\aries-terraform-aep-pgsql>aws lambda get-function-configuration --function-name myproject-dev-v2-kb-embed --query "Environment.Variables" --output json

aws: [ERROR]: An error occurred (ResourceNotFoundException) when calling the GetFunctionConfiguration operation: Function not found: arn:aws:lambda:us-east-1:387340471575:function:myproject-dev-v2-kb-embed

Additional error details:
Type: User

C:\terraform\aries-terraform-aep-pgsql>$url = aws lambda get-function --function-name myproject-dev-v2-kb-embed --query "Code.Location" --output text
'$url' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql
