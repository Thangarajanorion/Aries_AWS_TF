aws ec2 describe-security-groups --region us-east-2 --group-ids sg-0a314a84cf257d037 --query "SecurityGroups[].IpPermissionsEgress[].[IpProtocol,FromPort,ToPort,IpRanges[].CidrIp]" --output json
[
    [
        "-1",
        null,
        null,
        [
            "0.0.0.0/0"
        ]
    ]
]


C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text
0       1       IN_PROGRESS


C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].events[0:5].message" --output text
(service aep-demo-aries-backend, taskSet ecs-svc/4749493332797792889) has begun draining connections on 1 tasks.        (service aep-demo-aries-backend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)    (service aep-demo-aries-backend) registered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)      (service aep-demo-aries-backend) has started 1 tasks: (task de35acdf1b5744c9af19c146f5b2b6d3).  (service aep-demo-aries-backend, taskSet ecs-svc/5003067346600713114) has begun draining connections on 1 tasks.


C:\Users\s409387>
C:\Users\s409387>How to read it:
C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].events[0:5].message" --output text
(service aep-demo-aries-backend, taskSet ecs-svc/4749493332797792889) has begun draining connections on 1 tasks.        (service aep-demo-aries-backend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)    (service aep-demo-aries-backend) registered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)      (service aep-demo-aries-backend) has started 1 tasks: (task de35acdf1b5744c9af19c146f5b2b6d3).  (service aep-demo-aries-backend, taskSet ecs-svc/5003067346600713114) has begun draining connections on 1 tasks.


C:\Users\s409387>
