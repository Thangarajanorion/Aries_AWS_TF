pending-files/
approved-files/
archived-files/


aws iam set-default-policy-version --policy-arn arn:aws:iam::198376985252:policy/gts-oiaries-dev-s3-access-policy --version-id v2 --region us-east-2


aws iam simulate-principal-policy --policy-source-arn arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role --action-names s3:ListBucket s3:GetObject s3:PutObject s3:DeleteObject --resource-arns arn:aws:s3:::aep-demo-aries-knowledge-bucket arn:aws:s3:::aep-demo-aries-knowledge-bucket/approved-files/test.md --region us-east-2 --output table
