aws iam get-role --role-name AWSServiceRoleForAmazonOpenSearchIngestionService --query "Role.{arn:Arn,created:CreateDate,trust:AssumeRolePolicyDocument.Statement[0].Principal.Service}" --output json.


./guru_create_osi_pipelines.sh
