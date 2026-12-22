########################################
# ECS Backend Task Role - CloudWatch read access (read-only)
# Used by the ARIES agents (RCA / SRE tools such as cw_list_log_groups) to
# read logs, metrics and X-Ray traces in this account and region. No write, delete or
# configuration changes.
########################################

resource "aws_iam_role_policy" "backend_cloudwatch_read" {
  name = "${var.name_prefix}-backend-cloudwatch-read"
  role = aws_iam_role.ecs_backend_task_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        # Listing log groups cannot be limited to specific groups
        Sid      = "ListLogGroups"
        Effect   = "Allow"
        Action   = ["logs:DescribeLogGroups"]
        Resource = "*"
      },
      {
        Sid    = "ReadLogs"
        Effect = "Allow"
        Action = [
          "logs:DescribeLogStreams",
          "logs:GetLogEvents",
          "logs:FilterLogEvents",
          "logs:StartQuery"
        ]
        Resource = [
          "arn:aws:logs:${var.aws_region}:${var.aws_account_id}:log-group:*",
          "arn:aws:logs:${var.aws_region}:${var.aws_account_id}:log-group:*:log-stream:*"
        ]
      },
      {
        # Logs Insights query results / stop are not resource-scoped
        Sid      = "LogsInsightsResults"
        Effect   = "Allow"
        Action   = ["logs:GetQueryResults", "logs:StopQuery", "logs:DescribeQueries"]
        Resource = "*"
      },
      {
        Sid    = "ReadMetricsAndAlarms"
        Effect = "Allow"
        Action = [
          "cloudwatch:GetMetricData",
          "cloudwatch:GetMetricStatistics",
          "cloudwatch:ListMetrics",
          "cloudwatch:DescribeAlarms",
          "cloudwatch:DescribeAlarmHistory"
        ]
        Resource = "*"
      },
      {
        # X-Ray traces and service map (read-only), used by the RCA agent
        Sid    = "ReadXRay"
        Effect = "Allow"
        Action = [
          "xray:GetServiceGraph",
          "xray:GetTraceSummaries",
          "xray:BatchGetTraces",
          "xray:GetTraceGraph",
          "xray:GetGroups",
          "xray:GetInsightSummaries"
        ]
        Resource = "*"
      }
    ]
  })
}
