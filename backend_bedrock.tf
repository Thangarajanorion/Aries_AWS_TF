VER=$(aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policyVersion" --output text)

aws opensearchserverless update-security-policy --region us-east-2 --type network --name aep-demo-aries-net --policy-version "$VER" --policy '[{"AllowFromPublic":false,"SourceVPCEs":["vpce-038b1b8c2b1fb17b4","vpce-0ee8f7d4a41162c00"],"SourceServices":["bedrock.amazonaws.com"],"Rules":[{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"collection"},{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"dashboard"}]}]'
~ $ VER=$(aws opensearchserverless get-security-policy --region us-east-2 --type network --name aep-demo-aries-net --query "securityPolicyDetail.policyVersion" --output text)

~ $ aws opensearchserverless update-security-policy --region us-east-2 --type network --name aep-demo-aries-net --policy-version "$VER" --policy '[{"AllowFromPublic":false,"SourceVPCEs":["vpce-038b1b8c2b1fb17b4","vpce-0ee8f7d4a41162c00"],"SourceServices":["bedrock.amazonaws.com"],"Rules":[{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"collection"},{"Resource":["collection/aep-demo-aries-kb"],"ResourceType":"dashboard"}]}]'

{

    "securityPolicyDetail": {

        "type": "network",

        "name": "aep-demo-aries-net",

        "policyVersion": "MTc5NzI3MTczMDk3N18z",

        "policy": [

            {

                "AllowFromPublic": false,

                "SourceVPCEs": [

                    "vpce-038b1b8c2b1fb17b4",

                    "vpce-0ee8f7d4a41162c00"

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

        ],

        "createdDate": 1796307939896,

        "lastModifiedDate": 1797271730977

    }

}
 
