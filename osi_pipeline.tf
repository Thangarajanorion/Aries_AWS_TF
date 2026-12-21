########################################
# ARIES - OpenSearch Ingestion (OSI) for OpenSearch Serverless
#
# Why: the collection is VECTORSEARCH, which rejects documents that carry
# their own ID. ARIES's in-app pipeline sends IDs, so nothing gets indexed.
# OSI writes without an ID (OpenSearch generates it), as on the ARIES test site.
#
# Flow (same design as the test site, account 427025828071 / eu-north-1):
#   ARIES approves a document -> JSON chunks in S3 (approved folder)
#   -> OSI scans the folder every 5 min (skips .md / .pdf)
#   -> Lambda adds the Titan v2 embedding (field "embedding", 1024 dims)
#   -> OSI writes each chunk into the index, without a document ID
#
# After apply (outside Terraform):
#   1. Guru adds the pipeline role to the collection's data access policy.
#   2. ARIES: Ingestion mode = AWS OpenSearch Ingestion (OSI).
#   3. Stop the pipelines when not testing (they bill per hour while running).
########################################

locals {
  osi_name = "aep-demo-aries"

  # ARIES network (VPC and the three private subnets used by ECS)
  osi_vpc_id     = "vpc-0bee26f8fe1b724b8"
  osi_subnet_ids = ["subnet-0ead5c457a155d8c1", "subnet-07c2722ae346deedc", "subnet-00b91cc1c13e3e4f9"]

  # OpenSearch Serverless collection (existing, created by AEP)
  osi_collection_endpoint = "https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com"
  osi_collection_arn      = "arn:aws:aoss:us-east-2:387340471575:collection/0r09ws8b3k6na7y663cj"
  osi_network_policy_name = "aep-demo-aries-net"

  # Buckets and the folders ARIES writes approved items to
  osi_knowledge_bucket = "aep-demo-aries-knowledge-bucket"
  osi_knowledge_prefix = "approved-files/"
  osi_incidents_bucket = "aep-demo-aries-incidents-bucket"
  osi_incidents_prefix = "approved-incidents/" # CONFIRM: must match the Incidents "approved" folder in ARIES

  # Indexes ARIES searches (created on 15-12)
  osi_knowledge_index = "aries-ops-knowledge-idx"
  osi_incidents_index = "aries-incidents-idx"

  osi_region = "us-east-2"
}

########################################
# 1. Embedding Lambda (same code as the test site)
########################################

data "archive_file" "kb_embed" {
  type        = "zip"
  source_file = "${path.module}/lambda/kb_embed/lambda_function.py"
  output_path = "${path.module}/lambda/kb_embed.zip"
}

resource "aws_iam_role" "kb_embed_lambda" {
  name                 = "${local.osi_name}-kb-embed-lambda-role"
  permissions_boundary = var.iam_permissions_boundary_arn
  tags                 = var.tags

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "lambda.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy_attachment" "kb_embed_basic" {
  role       = aws_iam_role.kb_embed_lambda.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

resource "aws_iam_role_policy" "kb_embed_titan" {
  name = "invoke-titan-embed-v2"
  role = aws_iam_role.kb_embed_lambda.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["bedrock:InvokeModel"]
      Resource = "arn:aws:bedrock:${local.osi_region}::foundation-model/amazon.titan-embed-text-v2:0"
    }]
  })
}

resource "aws_lambda_function" "kb_embed" {
  function_name    = "${local.osi_name}-kb-embed"
  role             = aws_iam_role.kb_embed_lambda.arn
  runtime          = "python3.12"
  handler          = "lambda_function.lambda_handler"
  timeout          = 60
  memory_size      = 512
  filename         = data.archive_file.kb_embed.output_path
  source_code_hash = data.archive_file.kb_embed.output_base64sha256
  tags             = var.tags

  environment {
    variables = {
      EMBED_MODEL_ID      = "amazon.titan-embed-text-v2:0"
      EMBED_DIMENSIONS    = "1024"
      VECTOR_FIELD        = "embedding" # matches the AEP indexes (test site uses "vector")
      TEXT_FIELD          = "content"
      FALLBACK_TEXT_FIELD = "title"
      BATCH_KEY           = "documents"
    }
  }

  depends_on = [aws_iam_role_policy_attachment.kb_embed_basic]
}

########################################
# 2. Pipeline role (assumed by OSI)
########################################

resource "aws_iam_role" "osi_pipeline" {
  name                 = "${local.osi_name}-osi-pipeline"
  permissions_boundary = var.iam_permissions_boundary_arn
  tags                 = var.tags

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "osis-pipelines.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_role_policy" "osi_pipeline" {
  name = "osi-pipeline-policy"
  role = aws_iam_role.osi_pipeline.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "ReadApprovedItems"
        Effect = "Allow"
        Action = ["s3:GetObject", "s3:ListBucket", "s3:GetBucketLocation"]
        Resource = [
          "arn:aws:s3:::${local.osi_knowledge_bucket}",
          "arn:aws:s3:::${local.osi_knowledge_bucket}/*",
          "arn:aws:s3:::${local.osi_incidents_bucket}",
          "arn:aws:s3:::${local.osi_incidents_bucket}/*"
        ]
      },
      {
        Sid      = "ListBuckets"
        Effect   = "Allow"
        Action   = ["s3:ListAllMyBuckets"]
        Resource = "*"
      },
      {
        Sid      = "WriteToCollection"
        Effect   = "Allow"
        Action   = ["aoss:APIAccessAll"]
        Resource = local.osi_collection_arn
      },
      {
        Sid      = "DescribeCollection"
        Effect   = "Allow"
        Action   = ["aoss:BatchGetCollection"]
        Resource = "*"
      },
      {
        # Lets OSI add its own VPC endpoint to the collection's network policy
        Sid      = "NetworkPolicy"
        Effect   = "Allow"
        Action   = ["aoss:GetSecurityPolicy", "aoss:UpdateSecurityPolicy"]
        Resource = "*"
      },
      {
        Sid      = "InvokeEmbedLambda"
        Effect   = "Allow"
        Action   = ["lambda:InvokeFunction"]
        Resource = aws_lambda_function.kb_embed.arn
      }
    ]
  })
}

########################################
# 3. Network and logs
########################################

resource "aws_security_group" "osi_pipeline" {
  name        = "${local.osi_name}-osi-pipeline-sg"
  description = "OSI pipelines (outbound to OpenSearch Serverless and AWS APIs)"
  vpc_id      = local.osi_vpc_id
  tags        = var.tags

  egress {
    description = "HTTPS out"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_cloudwatch_log_group" "osi" {
  # OSI requires the /aws/vendedlogs/ prefix
  name              = "/aws/vendedlogs/OpenSearchIngestion/${local.osi_name}"
  retention_in_days = 30
  tags              = var.tags
}

########################################
# 4. The two pipelines (copied from the test site)
########################################

locals {
  osi_knowledge_yaml = <<-YAML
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
                  name: "${local.osi_knowledge_bucket}"
                  filter:
                    include_prefix:
                      - "${local.osi_knowledge_prefix}"
                    exclude_suffix:
                      - ".pdf"
                      - ".md"
          codec:
            json: {}
          compression: "none"
          aws:
            region: "${local.osi_region}"
            sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
      processor:
        - add_entries:
            entries:
              - key: "source_key"
                value: "knowledge_approved"
                overwrite_if_key_exists: true
        - aws_lambda:
            function_name: "${aws_lambda_function.kb_embed.function_name}"
            invocation_type: "request-response"
            response_events_match: true
            batch:
              key_name: "documents"
              threshold:
                event_count: 10
                maximum_size: "3mb"
            tags_on_failure: ["lambda_embed_failure"]
            aws:
              region: "${local.osi_region}"
              sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
      sink:
        - opensearch:
            hosts:
              - "${local.osi_collection_endpoint}"
            index: "${local.osi_knowledge_index}"
            aws:
              serverless: true
              serverless_options:
                network_policy_name: "${local.osi_network_policy_name}"
              region: "${local.osi_region}"
              sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
  YAML

  osi_incidents_yaml = <<-YAML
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
                  name: "${local.osi_incidents_bucket}"
                  filter:
                    include_prefix:
                      - "${local.osi_incidents_prefix}"
                    exclude_suffix:
                      - ".pdf"
                      - ".md"
          codec:
            ndjson: {}
          compression: "none"
          aws:
            region: "${local.osi_region}"
            sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
      processor:
        - add_entries:
            entries:
              - key: "source_key"
                value: "incidents_approved"
                overwrite_if_key_exists: true
        - aws_lambda:
            function_name: "${aws_lambda_function.kb_embed.function_name}"
            invocation_type: "request-response"
            response_events_match: true
            batch:
              key_name: "documents"
              threshold:
                event_count: 10
                maximum_size: "3mb"
            tags_on_failure: ["lambda_embed_failure"]
            aws:
              region: "${local.osi_region}"
              sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
      sink:
        - opensearch:
            hosts:
              - "${local.osi_collection_endpoint}"
            index: "${local.osi_incidents_index}"
            aws:
              serverless: true
              serverless_options:
                network_policy_name: "${local.osi_network_policy_name}"
              region: "${local.osi_region}"
              sts_role_arn: "${aws_iam_role.osi_pipeline.arn}"
  YAML
}

resource "aws_osis_pipeline" "knowledge" {
  pipeline_name               = "${local.osi_name}-knowledge"
  min_units                   = 1
  max_units                   = 2
  pipeline_configuration_body = local.osi_knowledge_yaml
  tags                        = var.tags

  vpc_options {
    subnet_ids         = local.osi_subnet_ids
    security_group_ids = [aws_security_group.osi_pipeline.id]
  }

  log_publishing_options {
    is_logging_enabled = true
    cloudwatch_log_destination {
      log_group = aws_cloudwatch_log_group.osi.name
    }
  }

  depends_on = [aws_iam_role_policy.osi_pipeline]
}

resource "aws_osis_pipeline" "incidents" {
  pipeline_name               = "${local.osi_name}-incidents"
  min_units                   = 1
  max_units                   = 2
  pipeline_configuration_body = local.osi_incidents_yaml
  tags                        = var.tags

  vpc_options {
    subnet_ids         = local.osi_subnet_ids
    security_group_ids = [aws_security_group.osi_pipeline.id]
  }

  log_publishing_options {
    is_logging_enabled = true
    cloudwatch_log_destination {
      log_group = aws_cloudwatch_log_group.osi.name
    }
  }

  depends_on = [aws_iam_role_policy.osi_pipeline]
}

output "osi_pipeline_role_arn" {
  description = "Add this role to the collection's data access policy (aep-demo-aries-data)"
  value       = aws_iam_role.osi_pipeline.arn
}

output "osi_pipelines" {
  value = [aws_osis_pipeline.knowledge.pipeline_name, aws_osis_pipeline.incidents.pipeline_name]
}
