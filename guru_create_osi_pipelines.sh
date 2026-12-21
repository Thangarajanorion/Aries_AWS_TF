#!/bin/bash
# ARIES - create the two OpenSearch Ingestion pipelines (run in AWS CloudShell, us-east-2)
# The roles, embedding Lambda, security group and log group already exist (created by Terraform).
set -e
export AWS_REGION=us-east-2

SG=$(aws ec2 describe-security-groups --filters Name=group-name,Values=aep-demo-aries-osi-pipeline-sg --query "SecurityGroups[0].GroupId" --output text)
echo "Security group: $SG"
VPC='{"SubnetIds":["subnet-0ead5c457a155d8c1","subnet-07c2722ae346deedc","subnet-00b91cc1c13e3e4f9"],"SecurityGroupIds":["'"$SG"'"]}'
LOGS='{"IsLoggingEnabled":true,"CloudWatchLogDestination":{"LogGroup":"/aws/vendedlogs/OpenSearchIngestion/aep-demo-aries"}}'

cat > knowledge-pipeline.yaml <<'YAML'
version: "2"
knowledge-approved-pipeline:
  source:
    s3:
      acknowledgments: true
      scan:
        scheduling:
          interval: "PT5M"
        buckets:
          - bucket:
              name: "aep-demo-aries-knowledge-bucket"
              filter:
                include_prefix:
                  - "approved-files/"
                exclude_suffix:
                  - ".pdf"
                  - ".md"
      codec:
        json: {}
      compression: "none"
      aws:
        region: "us-east-2"
        sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
  processor:
    - add_entries:
        entries:
          - key: "source_key"
            value: "knowledge_approved"
            overwrite_if_key_exists: true
    - aws_lambda:
        function_name: "aep-demo-aries-kb-embed"
        invocation_type: "request-response"
        response_events_match: true
        batch:
          key_name: "documents"
          threshold:
            event_count: 10
            maximum_size: "3mb"
        tags_on_failure: ["lambda_embed_failure"]
        aws:
          region: "us-east-2"
          sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
  sink:
    - opensearch:
        hosts:
          - "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
        index: "aries-ops-knowledge-idx"
        aws:
          serverless: true
          serverless_options:
            network_policy_name: "aep-demo-aries-net"
          region: "us-east-2"
          sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
YAML

cat > incidents-pipeline.yaml <<'YAML'
version: "2"
incidents-approved-pipeline:
  source:
    s3:
      acknowledgments: true
      scan:
        scheduling:
          interval: "PT5M"
        buckets:
          - bucket:
              name: "aep-demo-aries-incidents-bucket"
              filter:
                include_prefix:
                  - "approved-incidents/"
                exclude_suffix:
                  - ".pdf"
                  - ".md"
      codec:
        ndjson: {}
      compression: "none"
      aws:
        region: "us-east-2"
        sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
  processor:
    - add_entries:
        entries:
          - key: "source_key"
            value: "incidents_approved"
            overwrite_if_key_exists: true
    - aws_lambda:
        function_name: "aep-demo-aries-kb-embed"
        invocation_type: "request-response"
        response_events_match: true
        batch:
          key_name: "documents"
          threshold:
            event_count: 10
            maximum_size: "3mb"
        tags_on_failure: ["lambda_embed_failure"]
        aws:
          region: "us-east-2"
          sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
  sink:
    - opensearch:
        hosts:
          - "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
        index: "aries-incidents-idx"
        aws:
          serverless: true
          serverless_options:
            network_policy_name: "aep-demo-aries-net"
          region: "us-east-2"
          sts_role_arn: "arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"
YAML

echo "== Validating"
aws osis validate-pipeline --pipeline-configuration-body file://knowledge-pipeline.yaml --query isValid
aws osis validate-pipeline --pipeline-configuration-body file://incidents-pipeline.yaml --query isValid

echo "== Creating aep-demo-aries-knowledge"
aws osis create-pipeline --pipeline-name aep-demo-aries-knowledge --min-units 1 --max-units 2 \
  --pipeline-configuration-body file://knowledge-pipeline.yaml \
  --vpc-options "$VPC" --log-publishing-options "$LOGS" \
  --tags Key=ProductName,Value=ARIES Key=Deployment,Value=aep_demo_ecs \
  --query "Pipeline.[PipelineName,Status]" --output text

echo "== Creating aep-demo-aries-incidents"
aws osis create-pipeline --pipeline-name aep-demo-aries-incidents --min-units 1 --max-units 2 \
  --pipeline-configuration-body file://incidents-pipeline.yaml \
  --vpc-options "$VPC" --log-publishing-options "$LOGS" \
  --tags Key=ProductName,Value=ARIES Key=Deployment,Value=aep_demo_ecs \
  --query "Pipeline.[PipelineName,Status]" --output text

echo "== Data access for the pipeline role"
aws opensearchserverless create-access-policy --type data --name aries-osi-pipeline \
  --description "ARIES OSI pipelines write access" \
  --policy '[{"Rules":[{"ResourceType":"collection","Resource":["collection/aep-demo-aries-kb"],"Permission":["aoss:DescribeCollectionItems","aoss:CreateCollectionItems","aoss:UpdateCollectionItems"]},{"ResourceType":"index","Resource":["index/aep-demo-aries-kb/*"],"Permission":["aoss:CreateIndex","aoss:UpdateIndex","aoss:DescribeIndex","aoss:ReadDocument","aoss:WriteDocument"]}],"Principal":["arn:aws:iam::387340471575:role/aep-demo-aries-osi-pipeline"]}]' \
  --query "accessPolicyDetail.name" --output text

echo "== Done. Pipelines take about 10-15 minutes to become ACTIVE:"
echo "aws osis list-pipelines --query \"Pipelines[].[PipelineName,Status]\" --output table"
