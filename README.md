aws logs tail /aws/vendedlogs/OpenSearchIngestion/aep-demo-aries --region us-east-2 --since 10m --format short


aws ssm get-parameters-by-path --region us-east-2 --path /aep-demo-aries/osi-scheduler --recursive --query "Parameters[].[Name,Value]" --output table


aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-knowledge --query "Pipeline.Status" --output text
aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-incidents --query "Pipeline.Status" --output text


C:\terraform\aries-terraform-aep-pgsql>aws logs tail /aws/vendedlogs/OpenSearchIngestion/aep-demo-aries --region us-east-2 --since 10m --format short
2026-12-22T10:35:36 2026-12-22T10:35:36.714 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:35:57 2026-12-22T10:35:57.310 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:36:06 2026-12-22T10:36:06.744 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:36:27 2026-12-22T10:36:27.343 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:36:36 2026-12-22T10:36:36.773 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:36:57 2026-12-22T10:36:57.375 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:37:06 2026-12-22T10:37:06.803 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:37:27 2026-12-22T10:37:27.407 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:37:36 2026-12-22T10:37:36.831 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:37:57 2026-12-22T10:37:57.439 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:38:06 2026-12-22T10:38:06.864 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:38:27 2026-12-22T10:38:27.477 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:38:36 2026-12-22T10:38:36.893 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:38:57 2026-12-22T10:38:57.509 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:39:06 2026-12-22T10:39:06.921 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:39:27 2026-12-22T10:39:27.543 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:39:36 2026-12-22T10:39:36.950 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:39:57 2026-12-22T10:39:57.613 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Found page of 4 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:39:57 2026-12-22T10:39:57.613 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:40:07 2026-12-22T10:40:07.016 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Found page of 0 objects from bucket aep-demo-aries-incidents-bucket
2026-12-22T10:40:07 2026-12-22T10:40:07.016 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-incidents-bucket
2026-12-22T10:40:27 2026-12-22T10:40:27.646 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:40:37 2026-12-22T10:40:37.045 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:40:57 2026-12-22T10:40:57.676 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:41:07 2026-12-22T10:41:07.082 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:41:27 2026-12-22T10:41:27.715 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:41:37 2026-12-22T10:41:37.114 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:41:57 2026-12-22T10:41:57.746 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:42:07 2026-12-22T10:42:07.146 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:42:27 2026-12-22T10:42:27.775 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:42:37 2026-12-22T10:42:37.174 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:42:57 2026-12-22T10:42:57.807 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:43:07 2026-12-22T10:43:07.203 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:43:27 2026-12-22T10:43:27.840 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:43:37 2026-12-22T10:43:37.232 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:43:57 2026-12-22T10:43:57.871 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:44:07 2026-12-22T10:44:07.267 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:44:27 2026-12-22T10:44:27.907 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:44:37 2026-12-22T10:44:37.297 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:44:57 2026-12-22T10:44:57.986 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Found page of 4 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:44:57 2026-12-22T10:44:57.986 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:45:07 2026-12-22T10:45:07.364 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Found page of 0 objects from bucket aep-demo-aries-incidents-bucket
2026-12-22T10:45:07 2026-12-22T10:45:07.364 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-incidents-bucket

C:\terraform\aries-terraform-aep-pgsql>aws ssm get-parameters-by-path --region us-east-2 --path /aep-demo-aries/osi-scheduler --recursive --query "Parameters[].[Name,Value]" --output table

C:\terraform\aries-terraform-aep-pgsql>aws ssm get-parameters-by-path --region us-east-2 --path /aep-demo-aries/osi-scheduler --recursive --query "Parameters[].[Name,Value]" --output table

C:\terraform\aries-terraform-aep-pgsql>
