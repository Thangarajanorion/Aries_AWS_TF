aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policy" --output json

[

    {

        "AllowFromPublic": false,

        "SourceVPCEs": [

            "vpce-038b1b8c2b1fb17b4"

        ],

        "Rules": [

            {

                "Resource": [

                    "collection/aep-demo-aries-kb"

                ],

                "ResourceType": "collection"

            },

            {

                "Resource": [

                    "collection/aep-demo-aries-kb"

                ],

                "ResourceType": "dashboard"

            }

        ],

        "SourceServices": [

            "bedrock.amazonaws.com"

        ]

    }

]
 
aws opensearchserverless list-vpc-endpoints --region us-east-2 --query "vpcEndpointSummaries[].[id,name,status]" --output table

------------------------------------------------------------------

|                        ListVpcEndpoints                        |

+-------------------------+----------------------------+---------+

|  vpce-038b1b8c2b1fb17b4 |  aep-demo-aries-aoss-vpce  |  ACTIVE |

|  vpce-0ee8f7d4a41162c00 |  aep-demo-aries-aoss-vpce  |  ACTIVE |

+-------------------------+----------------------------+---------+
 
