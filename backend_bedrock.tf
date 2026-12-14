aws opensearchserverless batch-get-vpc-endpoint --region us-east-2 --ids vpce-038b1b8c2b1fb17b4 vpce-0ee8f7d4a41162c00 --query "vpcEndpointDetails[].{id:id,vpc:vpcId,created:createdDate,status:status,subnets:subnetIds,sgs:securityGroupIds}" --output json
[
    {
        "id": "vpce-0ee8f7d4a41162c00",
        "vpc": "vpc-0bee26f8fe1b724b8",
        "created": 1796240944496,
        "status": "ACTIVE",
        "subnets": [
            "subnet-00b91cc1c13e3e4f9",
            "subnet-07c2722ae346deedc",
            "subnet-0ead5c457a155d8c1"
        ],
        "sgs": null
    },
    {
        "id": "vpce-038b1b8c2b1fb17b4",
        "vpc": "vpc-0bee26f8fe1b724b8",
        "created": 1796307843287,
        "status": "ACTIVE",
        "subnets": [
            "subnet-0ead5c457a155d8c1",
            "subnet-07c2722ae346deedc",
            "subnet-00b91cc1c13e3e4f9"
        ],
        "sgs": [
            "sg-0f89944db9f3b678d"
        ]
    }
]
has context menu
