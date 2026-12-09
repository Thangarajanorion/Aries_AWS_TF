
C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].networkConfiguration.awsvpcConfiguration.securityGroups" --output text
sg-0a314a84cf257d037


C:\Users\s409387>aws ec2 describe-security-groups --region us-east-2 --group-ids sg-04acf5606c1aae48f --query "SecurityGroups[].IpPermissions[].[FromPort,ToPort,UserIdGroupPairs[].GroupId,IpRanges[].CidrIp]" --output json
[
    [
        5432,
        5432,
        [
            "sg-0a314a84cf257d037",
            "sg-0902d0148d2009a28"
        ],
        []
    ]
]


C:\Users\s409387>aws ecs update-service --region us-east-2 --cluster aep-demo-aries-cluster --service aep-demo-aries-backend --force-new-deployment --query "service.deployments[0].rolloutState" --output text
IN_PROGRESS


C:\Users\s409387>aws ecs describe-services --region us-east-2 --cluster aep-demo-aries-cluster --services aep-demo-aries-backend --query "services[].[runningCount,desiredCount,deployments[0].rolloutState]" --output text
0       1       IN_PROGRESS


C:\Users\s409387>
