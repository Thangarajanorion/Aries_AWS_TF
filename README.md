C:\Users\s409387> aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[0].events[0:3].[createdAt,message]" --output text
2026-12-07T23:52:32.814000+05:30        (service aep-demo-aries-backend) has started 1 tasks: (task a535eae9defd4ff9acc6ee16af423d89).
2026-12-07T23:51:30.250000+05:30        (service aep-demo-aries-backend, taskSet ecs-svc/3093892617891670536) has begun draining connections on 1 tasks.
2026-12-07T23:51:30.246000+05:30        (service aep-demo-aries-backend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)


C:\Users\s409387> aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[0].events[0:3].[createdAt,message]" --output text
2026-12-07T23:53:33.945000+05:30        (service aep-demo-aries-backend, taskSet ecs-svc/3054143286393087530) has begun draining connections on 1 tasks.
2026-12-07T23:53:33.940000+05:30        (service aep-demo-aries-backend) deregistered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)
2026-12-07T23:53:12.628000+05:30        (service aep-demo-aries-backend) registered 1 targets in (target-group arn:aws:elasticloadbalancing:us-east-2:387340471575:targetgroup/aep-demo-aries-backend-tg/bf52598f6de4c46b)

