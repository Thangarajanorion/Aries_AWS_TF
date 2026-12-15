nection for Incidents, then run (cmd):

cmd
aws logs tail /ecs/aep-demo-aries-backend --region us-east-2 --since 5m --format short --filter-pattern "?opensearch ?OpenSearch ?aoss ?403 ?Forbidden ?AuthorizationException ?permission"

The wording matters. For example, "User does not have permissions for the requested resource" points to a different cause than a bare "403 Forbidden".

2. Is the OpenSearch IAM policy actually on the backend role in AWS?

Terraform defines it, but let's confirm it's live. You or Guru can run:

cmd
aws iam list-attached-role-policies --role-name aep-demo-aries-ecs-backend-task-role --query "AttachedPolicies[].PolicyName" --output table

✅ The list sh

https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com
