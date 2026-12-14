[
    {
        "Rules": [
            {
                "Resource": [
                    "collection/aep-demo-aries-kb"
                ],
                "Permission": [
                    "aoss:CreateCollectionItems",
                    "aoss:DeleteCollectionItems",
                    "aoss:UpdateCollectionItems",
                    "aoss:DescribeCollectionItems"
                ],
                "ResourceType": "collection"
            },
            {
                "Resource": [
                    "index/aep-demo-aries-kb/*"
                ],
                "Permission": [
                    "aoss:CreateIndex",
                    "aoss:DeleteIndex",
                    "aoss:UpdateIndex",
                    "aoss:DescribeIndex",
                    "aoss:ReadDocument",
                    "aoss:WriteDocument"
                ],
                "ResourceType": "index"
            }
        ],
        "Principal": [
            "arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role",
            "arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role",
            "arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com",
            "arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_CloudEngineer_72a5b17dc7efa95f/s350143@corp.aepsc.com"
        ]
    }
]$ aws opensearchserverless batch-get-collection --region us-east-2 --names aep-demo-aries-kb --query "collectionDetails[].[id,status,collectionEndpoint]" --output table

-------------------------------------------------------------------------------------------------

|                                      BatchGetCollection                                       |

+-----------------------+---------+-------------------------------------------------------------+

|  0r09ws8b3k6na7y663cj |  ACTIVE |  https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com  |

+-----------------------+---------+-------------------------------------------------------------+
 
$ aws opensearchserverless list-security-policies --region us-east-2 --type network --query "securityPolicySummaries[].name" --output table

------------------------

| ListSecurityPolicies |

+----------------------+

|  aep-demo-aries-net  |

+----------------------+
 
$ aws opensearchserverless list-access-policies --region us-east-2 --type data --query "accessPolicySummaries[].name" --output table

-------------------------

|  ListAccessPolicies   |

+-----------------------+

|  aep-demo-aries-data  |

+-----------------------+
 
