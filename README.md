C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount]" --output text
0       1


C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[0].events[0:5].[createdAt,message]" --output text
2026-12-07T23:39:16.787000+05:30        (service aep-demo-aries-backend) was unable to place a task. Reason: ResourceInitializationError: unable to pull secrets or registry auth: execution resource retrieval failed: unable to retrieve secret from asm: service call has been retried 1 time(s): invalid character 'j' looking for beginning of value.
2026-12-07T23:38:48.605000+05:30        (service aep-demo-aries-backend) has started 1 tasks: (task 10018efbbcfd48d4b09f781b10494d40).
2026-12-07T23:38:48.011000+05:30        (service aep-demo-aries-backend) has started 1 tasks: (task a35285d4e29444cb89d0c64eb8c43c4d).
2026-12-07T23:33:37.408000+05:30        (service aep-demo-aries-backend) was unable to place a task. Reason: ResourceInitializationError: unable to pull secrets or registry auth: execution resource retrieval failed: unable to retrieve secret from asm: service call has been retried 1 time(s): invalid character 'j' looking for beginning of value.
2026-12-07T23:33:11.254000+05:30        (service aep-demo-aries-backend) has started 1 tasks: (task be9746b7e44a4b849837ff332bdc00bb).


C:\Users\s409387>for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[stoppedAt,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

C:\Users\s409387>aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks arn:aws:ecs:us-east-2:387340471575:task/aep-demo-aries-cluster/020a5dc0fecc4d5ba4e9b82449612a94 --query "tasks[0].[stoppedAt,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
2026-12-07T23:12:51.400000+05:30        ResourceInitializationError: unable to pull secrets or registry auth: execution resource retrieval failed: unable to retrieve secret from asm: service call has been retried 1 time(s): failed to fetch secret arn:aws:secretsmanager:us-east-2:387340471575:secret:aep-demo-aries-backend-secrets-YsKZkD from secrets manager: operation error Secrets Manager: GetSecretValue, https response error StatusCode: 400, RequestID: bd901b44-257f-4a39-b399-f2307260ec8d, ResourceNotFoundException: Secrets Manager can't find the specified secret value for staging label: AWSCURRENT  None    None


C:\Users\s409387>aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-backend --desired-status RUNNING --output text

C:\Users\s409387>
