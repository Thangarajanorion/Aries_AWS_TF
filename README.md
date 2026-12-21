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
