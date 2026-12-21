aws iam get-role --role-name AWSServiceRoleForAmazonOpenSearchIngestionService --query "Role.Arn" --output text

aws iam create-service-linked-role --aws-service-name osis.amazonaws.com


./guru_create_osi_pipelines.sh
