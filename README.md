Knowledge base ID: JPAYT4GPBD
 $ aws bedrock-agent get-knowledge-base --region us-east-2 --knowledge-base-id JPAYT4GPBD

{

    "knowledgeBase": {

        "knowledgeBaseId": "JPAYT4GPBD",

        "name": "aep-demo-aries-kb",

        "knowledgeBaseArn": "arn:aws:bedrock:us-east-2:387340471575:knowledge-base/JPAYT4GPBD",

        "roleArn": "arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role",

        "knowledgeBaseConfiguration": {

            "type": "VECTOR",

            "vectorKnowledgeBaseConfiguration": {

                "embeddingModelArn": "arn:aws:bedrock:us-east-2::foundation-model/amazon.titan-embed-text-v2:0"

            }

        },

        "storageConfiguration": {

            "type": "OPENSEARCH_SERVERLESS",

            "opensearchServerlessConfiguration": {

                "collectionArn": "arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj",

                "vectorIndexName": "aep-demo-aries-kb-idx",

                "fieldMapping": {

                    "vectorField": "embedding",

                    "textField": "text",

                    "metadataField": "metadata"

                }

            }

        },

        "status": "ACTIVE",

        "createdAt": "2026-12-07T15:08:17.439390+00:00",

        "updatedAt": "2026-12-07T15:08:17.439390+00:00"

    }

}

~ $
 
Data source ID: HCF1MPRFOX
 
Gateway ID: aep-demo-aries-gateway-huy6rdqygn
 
arn   |  arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/aep-demo-aries-gateway-huy6rdqygn        |

|  status|  READY                                                                                             |

|  url   |  https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp   |

+--------+--------------------------------------------------------------------------------------------------
 
while true; do s=$(aws bedrock-agentcore-control list-gateway-targets --region us-east-2 --gateway-identifier $GW --query "items[0].status" --output text); echo "$(date +%T) $s"; [ "$s" != "CREATING" ] && break; sleep 20; done
 
aws bedrock-agentcore-control get-gateway --region us-east-2 --gateway-identifier $GW --query "{id:gatewayId,status:status,url:gatewayUrl,arn:gatewayArn}" --output table
 
arn   |  arn:aws:bedrock-agentcore:us-east-2:387340471575:gateway/aep-demo-aries-gateway-huy6rdqygn        |

|  id    |  aep-demo-aries-gateway-huy6rdqygn                                                                 |

|  status|  READY                                                                                             |

|  url   |  https://aep-demo-aries-gateway-huy6rdqygn.gateway.bedrock-agentcore.us-east-2.amazonaws.com/mcp
 
