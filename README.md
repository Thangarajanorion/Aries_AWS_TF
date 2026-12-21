aws iam get-role --role-name AWSServiceRoleForAmazonOpenSearchIngestionService --query "Role.{arn:Arn,created:CreateDate,trust:AssumeRolePolicyDocument.Statement[0].Principal.Service}" --output json.


./guru_create_osi_pipelines.sh


$ aws iam get-role --role-name AWSServiceRoleForAmazonOpenSearchIngestionService --query "Role.{arn:Arn,created:CreateDate,trust:AssumeRolePolicyDocument.Statement[0].Principal.Service}" --output json
{
    "arn": "arn:aws:iam::387340471575:role/aws-service-role/osis.amazonaws.com/AWSServiceRoleForAmazonOpenSearchIngestionService",
    "created": "2026-12-21T16:38:06+00:00",
    "trust": "osis.amazonaws.com"
}


aws osis list-pipelines --query "Pipelines[].[PipelineName,Status]" --output table
