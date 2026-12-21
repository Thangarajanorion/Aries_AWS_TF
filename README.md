{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "ManageAriesOsiPipelines",
      "Effect": "Allow",
      "Action": [
        "osis:CreatePipeline",
        "osis:GetPipeline",
        "osis:UpdatePipeline",
        "osis:DeletePipeline",
        "osis:StartPipeline",
        "osis:StopPipeline",
        "osis:TagResource",
        "osis:UntagResource",
        "osis:ListTagsForResource"
      ],
      "Resource": "arn:aws:osis:us-east-2:387340471575:pipeline/aep-demo-aries-*"
    },
    {
      "Sid": "OsiAccountLevel",
      "Effect": "Allow",
      "Action": [
        "osis:ListPipelines",
        "osis:ValidatePipeline",
        "osis:GetPipelineBlueprint",
        "osis:ListPipelineBlueprints"
      ],
      "Resource": "*"
    },
    {
      "Sid": "PassPipelineRole",
      "Effect": "Allow",
      "Action": "iam:PassRole",
      "Resource": "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline",
      "Condition": {
        "StringEquals": { "iam:PassedToService": "osis-pipelines.amazonaws.com" }
      }
    },
    {
      "Sid": "OsiServiceLinkedRole",
      "Effect": "Allow",
      "Action": "iam:CreateServiceLinkedRole",
      "Resource": "arn:aws:iam::*:role/aws-service-role/osis.amazonaws.com/*",
      "Condition": {
        "StringEquals": { "iam:AWSServiceName": "osis.amazonaws.com" }
      }
    },
    {
      "Sid": "OsiLogDelivery",
      "Effect": "Allow",
      "Action": [
        "logs:CreateLogDelivery",
        "logs:GetLogDelivery",
        "logs:UpdateLogDelivery",
        "logs:DeleteLogDelivery",
        "logs:ListLogDeliveries",
        "logs:PutResourcePolicy",
        "logs:DescribeResourcePolicies"
      ],
      "Resource": "*"
    },
    {
      "Sid": "OpenSearchAccessPolicies",
      "Effect": "Allow",
      "Action": [
        "aoss:CreateAccessPolicy",
        "aoss:UpdateAccessPolicy",
        "aoss:GetAccessPolicy",
        "aoss:ListAccessPolicies",
        "aoss:GetSecurityPolicy",
        "aoss:ListSecurityPolicies",
        "aoss:BatchGetCollection"
      ],
      "Resource": "*"
    }
  ]
}


{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Sid": "BedrockKnowledgeBase",
      "Effect": "Allow",
      "Action": [
        "bedrock:ListDataSources",
        "bedrock:GetDataSource",
        "bedrock:StartIngestionJob",
        "bedrock:GetIngestionJob",
        "bedrock:ListIngestionJobs",
        "bedrock:Retrieve",
        "bedrock:GetKnowledgeBase"
      ],
      "Resource": "arn:aws:bedrock:us-east-2:387340471575:knowledge-base/*"
    },
    {
      "Sid": "BedrockModelsRead",
      "Effect": "Allow",
      "Action": [
        "bedrock:ListInferenceProfiles",
        "bedrock:GetInferenceProfile",
        "bedrock:ListFoundationModels",
        "bedrock:ListKnowledgeBases"
      ],
      "Resource": "*"
    },
    {
      "Sid": "TitanTest",
      "Effect": "Allow",
      "Action": "bedrock:InvokeModel",
      "Resource": "arn:aws:bedrock:us-east-2::foundation-model/amazon.titan-embed-text-v2:0"
    },
    {
      "Sid": "CostExport",
      "Effect": "Allow",
      "Action": [
        "bcm-data-exports:CreateExport",
        "bcm-data-exports:GetExport",
        "bcm-data-exports:ListExports",
        "bcm-data-exports:UpdateExport",
        "bcm-data-exports:GetTable",
        "bcm-data-exports:ListTables"
      ],
      "Resource": "*"
    },
    {
      "Sid": "OpenSearchNetwork",
      "Effect": "Allow",
      "Action": [
        "aoss:UpdateSecurityPolicy",
        "aoss:ListVpcEndpoints",
        "aoss:BatchGetVpcEndpoint",
        "aoss:DeleteVpcEndpoint"
      ],
      "Resource": "*"
    },
    {
      "Sid": "AriesManagedPolicies",
      "Effect": "Allow",
      "Action": [
        "iam:CreatePolicyVersion",
        "iam:DeletePolicyVersion",
        "iam:DeletePolicy"
      ],
      "Resource": "arn:aws:iam::387340471575:policy/aep-demo-aries-*"
    },
    {
      "Sid": "IamSimulation",
      "Effect": "Allow",
      "Action": "iam:SimulatePrincipalPolicy",
      "Resource": "arn:aws:iam::387340471575:role/aep-demo-aries-*"
    },
    {
      "Sid": "Route53Changes",
      "Effect": "Allow",
      "Action": "route53:GetChange",
      "Resource": "arn:aws:route53:::change/*"
    }
  ]
}
