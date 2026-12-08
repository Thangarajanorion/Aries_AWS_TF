C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
------------------------------------------------------
|                  DescribeServices                  |
+--------------------------+----+----+---------------+
|  aep-demo-aries-backend  |  1 |  1 |  COMPLETED    |
|  aep-demo-aries-frontend |  1 |  1 |  IN_PROGRESS  |
+--------------------------+----+----+---------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend aep-demo-aries-frontend --query "services[].[serviceName,runningCount,desiredCount,deployments[0].rolloutState]" --output table
------------------------------------------------------
|                  DescribeServices                  |
+--------------------------+----+----+---------------+
|  aep-demo-aries-backend  |  1 |  1 |  COMPLETED    |
|  aep-demo-aries-frontend |  1 |  1 |  IN_PROGRESS  |
+--------------------------+----+----+---------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev> aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-frontend --query "services[0].events[0:6].[createdAt,message]" --output text
2026-12-08T12:38:45.222000+05:30        (service aep-demo-aries-frontend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257)
2026-12-08T12:38:45.129000+05:30        (service aep-demo-aries-frontend, taskSet ecs-svc/3205470340410270256) has begun draining connections on 1 tasks.
2026-12-08T12:38:45.118000+05:30        (service aep-demo-aries-frontend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257)
2026-12-08T12:38:35.321000+05:30        (service aep-demo-aries-frontend) has stopped 1 running tasks: (task 9629e3f658674112a4f9f7f1092c983f).
2026-12-08T12:38:35.296000+05:30        (service aep-demo-aries-frontend) (task 9629e3f658674112a4f9f7f1092c983f) (port 80) is unhealthy in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257) due to (reason Health checks failed).
2026-12-08T12:37:28.223000+05:30        (service aep-demo-aries-frontend) registered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257)


C:\terraform\aries-terraform-aep-pgsql\environments\dev>or /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-frontend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[taskDefinitionArn,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
'or' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev> /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-frontend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[taskDefinitionArn,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
'/f' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>for /f %t in ('aws ecs list-tasks --region us-east-2 --cluster aep-demo-aries-cluster --service-name aep-demo-aries-frontend --desired-status STOPPED --query "taskArns[0]" --output text') do aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks %t --query "tasks[0].[taskDefinitionArn,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws ecs describe-tasks --region us-east-2 --cluster aep-demo-aries-cluster --tasks arn:aws:ecs:us-east-2:387340471575:task/aep-demo-aries-cluster/16549014a6384db88d95f5f73ab48c03 --query "tasks[0].[taskDefinitionArn,stoppedReason,containers[0].reason,containers[0].exitCode]" --output text
arn:aws:ecs:us-east-2:387340471575:task-definition/aep-demo-aries-frontend:2    Task failed ELB health checks in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-frontend-tg/0b5cbd6548946257)     None    0


C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws logs tail /ecs/aep-demo-aries-frontend --region us-east-2 --since 30m
2026-12-08T06:42:59.631000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:42:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:42:59.646000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:42:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:42:59.684000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:42:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:29.648000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:43:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:29.659000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:43:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:29.694000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:43:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:59.663000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:43:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:59.679000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:43:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:43:59.724000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:43:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:10.135000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-12-08T06:44:10.135000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 159#159: gracefully shutting down
2026-12-08T06:44:10.135000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 159#159: exiting
2026-12-08T06:44:10.135000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 159#159: exit
2026-12-08T06:44:10.137000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 160#160: gracefully shutting down
2026-12-08T06:44:10.137000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 160#160: exiting
2026-12-08T06:44:10.137000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 160#160: exit
2026-12-08T06:44:10.220000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 1#1: signal 17 (SIGCHLD) received from 159
2026-12-08T06:44:10.220000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 1#1: worker process 159 exited with code 0
2026-12-08T06:44:10.220000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 1#1: worker process 160 exited with code 0
2026-12-08T06:44:10.220000+00:00 frontend/frontend/d6ebeb64be584b609e353c17f8e66f20 2026/12/08 06:44:10 [notice] 1#1: exit
2026-12-08T06:44:29.671000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:44:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:29.710000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:44:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:29.728000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:44:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:59.696000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:44:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:59.738000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:44:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:44:59.752000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:44:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:05.524000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Applying environment configuration at runtime...
2026-12-08T06:45:05.531000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Updating REACT_APP_BASE_URL (encoded)
2026-12-08T06:45:06.870000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Updating REACT_APP_CLIENT_ID (encoded)
2026-12-08T06:45:08.384000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Updating REACT_APP_AUTHORITY (encoded)
2026-12-08T06:45:09.778000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Updating REACT_APP_REDIRECT_URI (encoded)
2026-12-08T06:45:11.166000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_AUTH_PROVIDER (not set — replacing placeholder with empty string)
2026-12-08T06:45:12.467000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_AUTH_ISSUER (not set — replacing placeholder with empty string)
2026-12-08T06:45:13.779000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_AUTH_SCOPES (not set — replacing placeholder with empty string)
2026-12-08T06:45:15.174000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_LOGIN_REDIRECT_URI (not set — replacing placeholder with empty string)
2026-12-08T06:45:16.477000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_AUTH_ROLES_CLAIM (not set — replacing placeholder with empty string)
2026-12-08T06:45:17.779000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_AUTH_ROLE_MAP (not set — replacing placeholder with empty string)
2026-12-08T06:45:19.075000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_MULTI_TENANT_POOLED_ENABLED (not set — replacing placeholder with empty string)
2026-12-08T06:45:20.367000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_PROJECT_NAME (not set — replacing placeholder with empty string)
2026-12-08T06:45:21.675000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ORG_NAME (not set — replacing placeholder with empty string)
2026-12-08T06:45:22.973000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_DB_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:24.274000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_NETWORKOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:25.563000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_INFRAOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:26.783000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_DEVOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:28.072000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_FINOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:29.365000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_PLATFORM_SETTINGS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:45:29.712000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:45:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:29.751000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:45:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:29.773000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:45:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:30.663000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ALLOW_REMOTE_OVERRIDE (not set — replacing placeholder with empty string)
2026-12-08T06:45:31.879000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_QUERY (not set — replacing placeholder with empty string)
2026-12-08T06:45:33.167000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_ADAPTERS (not set — replacing placeholder with empty string)
2026-12-08T06:45:34.465000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_SCHEMA (not set — replacing placeholder with empty string)
2026-12-08T06:45:35.673000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_AUDIT (not set — replacing placeholder with empty string)
2026-12-08T06:45:36.963000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_PERF (not set — replacing placeholder with empty string)
2026-12-08T06:45:38.174000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_OPS (not set — replacing placeholder with empty string)
2026-12-08T06:45:39.463000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_RCA (not set — replacing placeholder with empty string)
2026-12-08T06:45:40.672000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_MIGRATION (not set — replacing placeholder with empty string)
2026-12-08T06:45:41.965000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_FEDERATION (not set — replacing placeholder with empty string)
2026-12-08T06:45:43.182000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_COST (not set — replacing placeholder with empty string)
2026-12-08T06:45:44.466000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_DATA_QUALITY (not set — replacing placeholder with empty string)
2026-12-08T06:45:45.677000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_CAPACITY (not set — replacing placeholder with empty string)
2026-12-08T06:45:46.970000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_LINEAGE (not set — replacing placeholder with empty string)
2026-12-08T06:45:48.263000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_DRIFT (not set — replacing placeholder with empty string)
2026-12-08T06:45:49.477000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_REWRITE (not set — replacing placeholder with empty string)
2026-12-08T06:45:50.764000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_COMPLIANCE (not set — replacing placeholder with empty string)
2026-12-08T06:45:51.975000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_TEST_DATA (not set — replacing placeholder with empty string)
2026-12-08T06:45:53.379000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_EXPLAIN (not set — replacing placeholder with empty string)
2026-12-08T06:45:54.668000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_GUARDRAILS (not set — replacing placeholder with empty string)
2026-12-08T06:45:55.877000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_PILOT (not set — replacing placeholder with empty string)
2026-12-08T06:45:57.171000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Clearing REACT_APP_ENABLE_DB_FULL_SCAN (not set — replacing placeholder with empty string)
2026-12-08T06:45:58.469000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Allowing API origin in CSP connect-src: https://aries.cloud.aep.com wss://aries.cloud.aep.com
2026-12-08T06:45:58.472000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 Environment configuration applied. Starting Nginx...
2026-12-08T06:45:58.545000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: using the "epoll" event method
2026-12-08T06:45:58.563000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: nginx/1.31.10
2026-12-08T06:45:58.563000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: built by gcc 15.2.0 (Alpine 15.2.0)
2026-12-08T06:45:58.563000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: OS: Linux 6.1.190
2026-12-08T06:45:58.563000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 65535:65535
2026-12-08T06:45:58.564000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: start worker processes
2026-12-08T06:45:58.564000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: start worker process 158
2026-12-08T06:45:58.564000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:45:58 [notice] 1#1: start worker process 159
2026-12-08T06:45:59.731000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:45:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:59.762000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:45:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:45:59.794000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:45:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:09.171000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 10.203.0.74 - - [08/Dec/2026:06:46:09 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:09.216000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 10.203.0.154 - - [08/Dec/2026:06:46:09 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:09.388000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 10.203.0.56 - - [08/Dec/2026:06:46:09 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:29.735000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:46:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:29.763000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:46:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:29.797000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:46:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:59.755000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:46:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:59.785000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:46:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:46:59.818000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:46:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:29.783000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:47:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:29.807000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:47:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:29.828000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:47:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:59.813000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:47:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:59.837000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:47:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:47:59.849000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:47:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:29.844000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:48:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:29.868000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:48:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:29.880000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:48:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:59.875000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:48:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:59.884000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:48:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:48:59.898000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:48:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:29.887000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:49:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:29.913000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:49:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:29.928000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:49:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:59.915000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:49:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:59.934000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:49:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:49:59.958000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:49:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:50:29.931000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:50:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:50:29.964000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:50:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:50:29.986000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:50:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:50:59.961000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:50:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:50:59.995000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:50:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:51:00.047000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:51:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:51:29.965000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:51:29 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:51:30.013000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:51:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:51:30.027000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:51:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 158#158: gracefully shutting down
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 159#159: gracefully shutting down
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 159#159: exiting
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 158#158: exiting
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 158#158: exit
2026-12-08T06:51:34.804000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 159#159: exit
2026-12-08T06:51:34.883000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 1#1: signal 17 (SIGCHLD) received from 158
2026-12-08T06:51:34.883000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 1#1: worker process 158 exited with code 0
2026-12-08T06:51:34.883000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 1#1: worker process 159 exited with code 0
2026-12-08T06:51:34.883000+00:00 frontend/frontend/16549014a6384db88d95f5f73ab48c03 2026/12/08 06:51:34 [notice] 1#1: exit
2026-12-08T06:51:59.996000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:51:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:00.040000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:52:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:00.105000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:52:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:26.600000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Applying environment configuration at runtime...
2026-12-08T06:52:26.607000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Updating REACT_APP_BASE_URL (encoded)
2026-12-08T06:52:27.873000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Updating REACT_APP_CLIENT_ID (encoded)
2026-12-08T06:52:29.168000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Updating REACT_APP_AUTHORITY (encoded)
2026-12-08T06:52:30.016000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:52:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:30.068000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:52:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:30.112000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:52:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:52:30.474000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Updating REACT_APP_REDIRECT_URI (encoded)
2026-12-08T06:52:31.770000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_AUTH_PROVIDER (not set — replacing placeholder with empty string)
2026-12-08T06:52:32.985000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_AUTH_ISSUER (not set — replacing placeholder with empty string)
2026-12-08T06:52:34.285000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_AUTH_SCOPES (not set — replacing placeholder with empty string)
2026-12-08T06:52:35.582000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_LOGIN_REDIRECT_URI (not set — replacing placeholder with empty string)
2026-12-08T06:52:36.877000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_AUTH_ROLES_CLAIM (not set — replacing placeholder with empty string)
2026-12-08T06:52:38.165000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_AUTH_ROLE_MAP (not set — replacing placeholder with empty string)
2026-12-08T06:52:39.372000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_MULTI_TENANT_POOLED_ENABLED (not set — replacing placeholder with empty string)
2026-12-08T06:52:40.665000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_PROJECT_NAME (not set — replacing placeholder with empty string)
2026-12-08T06:52:41.966000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ORG_NAME (not set — replacing placeholder with empty string)
2026-12-08T06:52:43.265000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_DB_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:44.565000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_NETWORKOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:45.772000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_INFRAOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:47.072000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_DEVOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:48.271000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_FINOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:49.565000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_PLATFORM_SETTINGS_URL (not set — replacing placeholder with empty string)
2026-12-08T06:52:50.767000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ALLOW_REMOTE_OVERRIDE (not set — replacing placeholder with empty string)
2026-12-08T06:52:51.982000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_QUERY (not set — replacing placeholder with empty string)
2026-12-08T06:52:53.265000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_ADAPTERS (not set — replacing placeholder with empty string)
2026-12-08T06:52:54.466000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_SCHEMA (not set — replacing placeholder with empty string)
2026-12-08T06:52:55.669000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_AUDIT (not set — replacing placeholder with empty string)
2026-12-08T06:52:56.883000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_PERF (not set — replacing placeholder with empty string)
2026-12-08T06:52:58.165000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_OPS (not set — replacing placeholder with empty string)
2026-12-08T06:52:59.365000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_RCA (not set — replacing placeholder with empty string)
2026-12-08T06:53:00.047000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:53:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:00.096000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:53:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:00.186000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:53:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:00.571000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_MIGRATION (not set — replacing placeholder with empty string)
2026-12-08T06:53:01.781000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_FEDERATION (not set — replacing placeholder with empty string)
2026-12-08T06:53:03.065000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_COST (not set — replacing placeholder with empty string)
2026-12-08T06:53:04.276000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_DATA_QUALITY (not set — replacing placeholder with empty string)
2026-12-08T06:53:05.477000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_CAPACITY (not set — replacing placeholder with empty string)
2026-12-08T06:53:06.765000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_LINEAGE (not set — replacing placeholder with empty string)
2026-12-08T06:53:07.969000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_DRIFT (not set — replacing placeholder with empty string)
2026-12-08T06:53:09.177000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_REWRITE (not set — replacing placeholder with empty string)
2026-12-08T06:53:10.465000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_COMPLIANCE (not set — replacing placeholder with empty string)
2026-12-08T06:53:11.668000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_TEST_DATA (not set — replacing placeholder with empty string)
2026-12-08T06:53:12.879000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_EXPLAIN (not set — replacing placeholder with empty string)
2026-12-08T06:53:14.165000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_GUARDRAILS (not set — replacing placeholder with empty string)
2026-12-08T06:53:15.365000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_PILOT (not set — replacing placeholder with empty string)
2026-12-08T06:53:16.673000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Clearing REACT_APP_ENABLE_DB_FULL_SCAN (not set — replacing placeholder with empty string)
2026-12-08T06:53:17.966000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Allowing API origin in CSP connect-src: https://aries.cloud.aep.com wss://aries.cloud.aep.com
2026-12-08T06:53:17.968000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 Environment configuration applied. Starting Nginx...
2026-12-08T06:53:18.028000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: using the "epoll" event method
2026-12-08T06:53:18.028000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: nginx/1.31.10
2026-12-08T06:53:18.028000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: built by gcc 15.2.0 (Alpine 15.2.0)
2026-12-08T06:53:18.028000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: OS: Linux 6.1.190
2026-12-08T06:53:18.028000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 65535:65535
2026-12-08T06:53:18.029000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: start worker processes
2026-12-08T06:53:18.029000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: start worker process 158
2026-12-08T06:53:18.030000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:53:18 [notice] 1#1: start worker process 159
2026-12-08T06:53:30.050000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:53:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:30.116000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:53:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:30.166000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:53:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:34.384000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 10.203.0.56 - - [08/Dec/2026:06:53:34 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:34.445000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 10.203.0.74 - - [08/Dec/2026:06:53:34 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:53:34.445000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 10.203.0.154 - - [08/Dec/2026:06:53:34 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:00.107000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:54:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:00.120000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:54:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:00.181000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:54:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:30.087000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:54:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:30.137000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:54:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:54:30.197000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:54:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:00.121000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:55:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:00.146000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:55:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:00.234000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:55:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:30.142000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:55:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:30.166000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:55:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:55:30.247000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:55:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:00.145000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:56:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:00.197000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:56:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:00.258000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:56:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:30.174000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:56:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:30.227000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:56:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:56:30.274000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:56:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:00.208000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:57:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:00.249000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:57:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:00.290000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:57:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:30.233000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:57:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:30.256000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:57:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:57:30.323000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:57:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:00.266000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:58:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:00.286000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:58:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:00.350000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:58:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:30.275000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:58:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:30.312000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:58:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:30.377000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:58:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:58:55.739000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-12-08T06:58:55.740000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 158#158: gracefully shutting down
2026-12-08T06:58:55.740000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 158#158: exiting
2026-12-08T06:58:55.740000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 158#158: exit
2026-12-08T06:58:55.741000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 159#159: gracefully shutting down
2026-12-08T06:58:55.741000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 159#159: exiting
2026-12-08T06:58:55.741000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 159#159: exit
2026-12-08T06:58:55.825000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 1#1: signal 17 (SIGCHLD) received from 158
2026-12-08T06:58:55.825000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 1#1: worker process 158 exited with code 0
2026-12-08T06:58:55.825000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 1#1: worker process 159 exited with code 0
2026-12-08T06:58:55.825000+00:00 frontend/frontend/875fae06e199428dab109f5bb1f55de3 2026/12/08 06:58:55 [notice] 1#1: exit
2026-12-08T06:59:00.303000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:59:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:00.326000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:59:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:00.406000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:59:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:30.333000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:06:59:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:30.352000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:06:59:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:30.431000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:06:59:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T06:59:51.256000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Applying environment configuration at runtime...
2026-12-08T06:59:51.262000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Updating REACT_APP_BASE_URL (encoded)
2026-12-08T06:59:52.324000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Updating REACT_APP_CLIENT_ID (encoded)
2026-12-08T06:59:53.510000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Updating REACT_APP_AUTHORITY (encoded)
2026-12-08T06:59:54.616000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Updating REACT_APP_REDIRECT_URI (encoded)
2026-12-08T06:59:55.719000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_AUTH_PROVIDER (not set — replacing placeholder with empty string)
2026-12-08T06:59:56.817000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_AUTH_ISSUER (not set — replacing placeholder with empty string)
2026-12-08T06:59:57.922000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_AUTH_SCOPES (not set — replacing placeholder with empty string)
2026-12-08T06:59:59.023000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_LOGIN_REDIRECT_URI (not set — replacing placeholder with empty string)
2026-12-08T07:00:00.132000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_AUTH_ROLES_CLAIM (not set — replacing placeholder with empty string)
2026-12-08T07:00:00.347000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:00:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:00.355000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:00:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:00.435000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:00:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:01.229000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_AUTH_ROLE_MAP (not set — replacing placeholder with empty string)
2026-12-08T07:00:02.323000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_MULTI_TENANT_POOLED_ENABLED (not set — replacing placeholder with empty string)
2026-12-08T07:00:03.415000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_PROJECT_NAME (not set — replacing placeholder with empty string)
2026-12-08T07:00:04.528000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ORG_NAME (not set — replacing placeholder with empty string)
2026-12-08T07:00:05.628000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_DB_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:06.732000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_NETWORKOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:07.828000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_INFRAOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:08.932000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_DEVOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:10.019000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_FINOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:11.127000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_PLATFORM_SETTINGS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:00:12.219000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ALLOW_REMOTE_OVERRIDE (not set — replacing placeholder with empty string)
2026-12-08T07:00:13.311000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_QUERY (not set — replacing placeholder with empty string)
2026-12-08T07:00:14.409000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_ADAPTERS (not set — replacing placeholder with empty string)
2026-12-08T07:00:15.421000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_SCHEMA (not set — replacing placeholder with empty string)
2026-12-08T07:00:16.510000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_AUDIT (not set — replacing placeholder with empty string)
2026-12-08T07:00:17.610000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_PERF (not set — replacing placeholder with empty string)
2026-12-08T07:00:18.619000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_OPS (not set — replacing placeholder with empty string)
2026-12-08T07:00:19.710000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_RCA (not set — replacing placeholder with empty string)
2026-12-08T07:00:20.812000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_MIGRATION (not set — replacing placeholder with empty string)
2026-12-08T07:00:21.912000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_FEDERATION (not set — replacing placeholder with empty string)
2026-12-08T07:00:23.009000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_COST (not set — replacing placeholder with empty string)
2026-12-08T07:00:24.018000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_DATA_QUALITY (not set — replacing placeholder with empty string)
2026-12-08T07:00:25.116000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_CAPACITY (not set — replacing placeholder with empty string)
2026-12-08T07:00:26.211000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_LINEAGE (not set — replacing placeholder with empty string)
2026-12-08T07:00:27.310000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_DRIFT (not set — replacing placeholder with empty string)
2026-12-08T07:00:28.320000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_REWRITE (not set — replacing placeholder with empty string)
2026-12-08T07:00:29.418000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_COMPLIANCE (not set — replacing placeholder with empty string)
2026-12-08T07:00:30.348000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:00:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:30.356000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:00:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:30.434000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:00:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:30.511000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_TEST_DATA (not set — replacing placeholder with empty string)
2026-12-08T07:00:31.612000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_EXPLAIN (not set — replacing placeholder with empty string)
2026-12-08T07:00:32.709000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_GUARDRAILS (not set — replacing placeholder with empty string)
2026-12-08T07:00:33.720000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_PILOT (not set — replacing placeholder with empty string)
2026-12-08T07:00:34.811000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Clearing REACT_APP_ENABLE_DB_FULL_SCAN (not set — replacing placeholder with empty string)
2026-12-08T07:00:35.917000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Allowing API origin in CSP connect-src: https://aries.cloud.aep.com wss://aries.cloud.aep.com
2026-12-08T07:00:35.919000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 Environment configuration applied. Starting Nginx...
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: using the "epoll" event method
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: nginx/1.31.10
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: built by gcc 15.2.0 (Alpine 15.2.0)
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: OS: Linux 6.1.190
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 65535:65535
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: start worker processes
2026-12-08T07:00:35.931000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: start worker process 158
2026-12-08T07:00:35.932000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:00:35 [notice] 1#1: start worker process 159
2026-12-08T07:00:59.610000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 10.203.0.154 - - [08/Dec/2026:07:00:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:59.610000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 10.203.0.56 - - [08/Dec/2026:07:00:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:00:59.752000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 10.203.0.74 - - [08/Dec/2026:07:00:59 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:00.351000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:01:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:00.361000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:01:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:00.435000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:01:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:30.351000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:01:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:30.359000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:01:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:01:30.437000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:01:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:00.382000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:02:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:00.391000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:02:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:00.450000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:02:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:30.409000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:02:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:30.419000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:02:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:02:30.473000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:02:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:00.437000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:03:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:00.440000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:03:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:00.504000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:03:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:30.461000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:03:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:30.469000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:03:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:03:30.508000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:03:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:00.465000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:04:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:00.476000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:04:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:00.538000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:04:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:30.476000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:04:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:30.503000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:04:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:04:30.562000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:04:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:00.492000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:05:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:00.508000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:05:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:00.570000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:05:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:30.515000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:05:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:30.537000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:05:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:05:30.574000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:05:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:00.544000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:06:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:00.568000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:06:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:00.601000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:06:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:30.121000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: signal 3 (SIGQUIT) received, shutting down
2026-12-08T07:06:30.121000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 158#158: gracefully shutting down
2026-12-08T07:06:30.121000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 158#158: exiting
2026-12-08T07:06:30.121000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 158#158: exit
2026-12-08T07:06:30.122000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 159#159: gracefully shutting down
2026-12-08T07:06:30.122000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 159#159: exiting
2026-12-08T07:06:30.123000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 159#159: exit
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: signal 17 (SIGCHLD) received from 159
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: worker process 159 exited with code 0
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: signal 29 (SIGIO) received
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: signal 17 (SIGCHLD) received from 158
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: worker process 158 exited with code 0
2026-12-08T07:06:30.209000+00:00 frontend/frontend/ba29652031574b4683c3ce6d81353a10 2026/12/08 07:06:30 [notice] 1#1: exit
2026-12-08T07:06:30.575000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:06:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:30.593000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:06:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:06:30.631000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:06:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:00.606000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:07:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:00.624000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:07:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:00.662000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:07:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:22.906000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Applying environment configuration at runtime...
2026-12-08T07:07:22.915000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Updating REACT_APP_BASE_URL (encoded)
2026-12-08T07:07:24.180000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Updating REACT_APP_CLIENT_ID (encoded)
2026-12-08T07:07:25.481000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Updating REACT_APP_AUTHORITY (encoded)
2026-12-08T07:07:26.868000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Updating REACT_APP_REDIRECT_URI (encoded)
2026-12-08T07:07:28.168000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_AUTH_PROVIDER (not set — replacing placeholder with empty string)
2026-12-08T07:07:29.470000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_AUTH_ISSUER (not set — replacing placeholder with empty string)
2026-12-08T07:07:30.608000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:07:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:30.627000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:07:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:30.665000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:07:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:07:30.777000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_AUTH_SCOPES (not set — replacing placeholder with empty string)
2026-12-08T07:07:32.076000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_LOGIN_REDIRECT_URI (not set — replacing placeholder with empty string)
2026-12-08T07:07:33.465000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_AUTH_ROLES_CLAIM (not set — replacing placeholder with empty string)
2026-12-08T07:07:34.681000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_AUTH_ROLE_MAP (not set — replacing placeholder with empty string)
2026-12-08T07:07:35.983000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_MULTI_TENANT_POOLED_ENABLED (not set — replacing placeholder with empty string)
2026-12-08T07:07:37.275000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_PROJECT_NAME (not set — replacing placeholder with empty string)
2026-12-08T07:07:38.574000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ORG_NAME (not set — replacing placeholder with empty string)
2026-12-08T07:07:39.870000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_DB_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:41.167000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_NETWORKOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:42.381000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_INFRAOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:43.677000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_DEVOPS_AGENT_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:44.965000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_FINOPS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:46.174000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_PLATFORM_SETTINGS_URL (not set — replacing placeholder with empty string)
2026-12-08T07:07:47.465000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ALLOW_REMOTE_OVERRIDE (not set — replacing placeholder with empty string)
2026-12-08T07:07:48.684000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_QUERY (not set — replacing placeholder with empty string)
2026-12-08T07:07:49.970000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_ADAPTERS (not set — replacing placeholder with empty string)
2026-12-08T07:07:51.177000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_SCHEMA (not set — replacing placeholder with empty string)
2026-12-08T07:07:52.465000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_AUDIT (not set — replacing placeholder with empty string)
2026-12-08T07:07:53.680000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_PERF (not set — replacing placeholder with empty string)
2026-12-08T07:07:54.965000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_OPS (not set — replacing placeholder with empty string)
2026-12-08T07:07:56.177000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_RCA (not set — replacing placeholder with empty string)
2026-12-08T07:07:57.465000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_MIGRATION (not set — replacing placeholder with empty string)
2026-12-08T07:07:58.671000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_FEDERATION (not set — replacing placeholder with empty string)
2026-12-08T07:07:59.965000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_COST (not set — replacing placeholder with empty string)
2026-12-08T07:08:00.611000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:08:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:00.629000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:08:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:00.667000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:08:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:01.181000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_DATA_QUALITY (not set — replacing placeholder with empty string)
2026-12-08T07:08:02.480000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_CAPACITY (not set — replacing placeholder with empty string)
2026-12-08T07:08:03.773000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_LINEAGE (not set — replacing placeholder with empty string)
2026-12-08T07:08:05.065000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_DRIFT (not set — replacing placeholder with empty string)
2026-12-08T07:08:06.278000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_REWRITE (not set — replacing placeholder with empty string)
2026-12-08T07:08:07.568000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_COMPLIANCE (not set — replacing placeholder with empty string)
2026-12-08T07:08:08.787000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_TEST_DATA (not set — replacing placeholder with empty string)
2026-12-08T07:08:10.069000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_EXPLAIN (not set — replacing placeholder with empty string)
2026-12-08T07:08:11.369000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_GUARDRAILS (not set — replacing placeholder with empty string)
2026-12-08T07:08:12.678000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_PILOT (not set — replacing placeholder with empty string)
2026-12-08T07:08:13.965000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Clearing REACT_APP_ENABLE_DB_FULL_SCAN (not set — replacing placeholder with empty string)
2026-12-08T07:08:15.266000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Allowing API origin in CSP connect-src: https://aries.cloud.aep.com wss://aries.cloud.aep.com
2026-12-08T07:08:15.268000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f Environment configuration applied. Starting Nginx...
2026-12-08T07:08:15.333000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: using the "epoll" event method
2026-12-08T07:08:15.333000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: nginx/1.31.10
2026-12-08T07:08:15.333000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: built by gcc 15.2.0 (Alpine 15.2.0)
2026-12-08T07:08:15.333000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: OS: Linux 6.1.190
2026-12-08T07:08:15.333000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: getrlimit(RLIMIT_NOFILE): 65535:65535
2026-12-08T07:08:15.334000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: start worker processes
2026-12-08T07:08:15.334000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: start worker process 159
2026-12-08T07:08:15.335000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 2026/12/08 07:08:15 [notice] 1#1: start worker process 160
2026-12-08T07:08:28.355000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 10.203.0.74 - - [08/Dec/2026:07:08:28 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:28.371000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 10.203.0.56 - - [08/Dec/2026:07:08:28 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:28.389000+00:00 frontend/frontend/9629e3f658674112a4f9f7f1092c983f 10.203.0.154 - - [08/Dec/2026:07:08:28 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:30.612000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:08:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:30.631000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:08:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:08:30.670000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:08:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:00.615000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:09:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:00.634000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:09:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:00.673000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:09:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:30.644000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:09:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:30.663000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:09:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:09:30.702000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:09:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:00.673000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:10:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:00.682000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:10:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:00.731000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:10:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:30.700000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:10:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:30.710000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:10:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:10:30.760000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:10:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:00.728000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:11:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:00.740000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:11:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:00.768000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:11:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:30.744000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:11:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:30.770000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:11:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:11:30.799000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:11:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:00.758000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:12:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:00.801000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:12:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:00.826000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:12:00 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:30.788000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.154 - - [08/Dec/2026:07:12:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:30.827000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.56 - - [08/Dec/2026:07:12:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"
2026-12-08T07:12:30.854000+00:00 frontend/frontend/db69c93ff5ac44c190ca09e34843ca5a 10.203.0.74 - - [08/Dec/2026:07:12:30 +0000] "GET / HTTP/1.1" 200 1181 "-" "ELB-HealthChecker/2.0" "-"

C:\terraform\aries-terraf
