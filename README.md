PartitionCreationSupplier - Found page of 4 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:24:56 2026-12-22T10:24:56.473 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-knowledge-bucket
2026-12-22T10:25:06 2026-12-22T10:25:06.008 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Creating partitions for 0 S3 objects from bucket aep-demo-aries-incidents-bucket
2026-12-22T10:25:06 2026-12-22T10:25:06.008 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Found page of 0 objects from bucket aep-demo-aries-incidents-bucket
2026-12-22T10:25:26 2026-12-22T10:25:26.502 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:25:36 2026-12-22T10:25:36.035 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:25:56 2026-12-22T10:25:56.532 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:26:06 2026-12-22T10:26:06.069 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:26:26 2026-12-22T10:26:26.565 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:26:36 2026-12-22T10:26:36.102 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:26:56 2026-12-22T10:26:56.594 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:27:06 2026-12-22T10:27:06.131 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:27:26 2026-12-22T10:27:26.623 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:27:36 2026-12-22T10:27:36.159 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:27:56 2026-12-22T10:27:56.650 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet
2026-12-22T10:28:06 2026-12-22T10:28:06.187 [s3-source-scan-1] INFO  org.opensearch.dataprepper.plugins.source.s3.S3ScanPartitionCreationSupplier - Skipping scan as the interval of 300 seconds has not been reached yet

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws cloudwatch list-metrics --region us-east-2 --namespace AWS/OSIS --dimensions Name=PipelineName,Value=aep-demo-aries-knowledge --query "Metrics[].MetricName" --output table
--------------------------------------------------------------------------------------------
|                                        ListMetrics                                       |
+------------------------------------------------------------------------------------------+
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.s3.s3ObjectReadTimeElapsed.sum                              |
|  knowledge-approved-pipeline.aws_lambda_processor.requestPayloadSize.sum                 |
|  knowledge-approved-pipeline.source-coordinator.noPartitionsAcquired.count               |
|  knowledge-approved-pipeline.opensearch.bulkBadRequestErrors.count                       |
|  knowledge-approved-pipeline.add_entries.timeElapsed.max                                 |
|  knowledge-approved-pipeline.opensearch.recordsIn.count                                  |
|  knowledge-approved-pipeline.BlockingBuffer.writeTimeElapsed.max                         |
|  knowledge-approved-pipeline.s3.s3ObjectsEvents.max                                      |
|  knowledge-approved-pipeline.BlockingBuffer.bufferUsage.value                            |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.opensearch.bulkRequestSizeBytes.sum                         |
|  knowledge-approved-pipeline.BlockingBuffer.writeTimeouts.count                          |
|  knowledge-approved-pipeline.aws_lambda_processor.lambdaFunctionLatency.max              |
|  knowledge-approved-pipeline.aws_lambda_processor.requestPayloadSize.count               |
|  knowledge-approved-pipeline.BlockingBuffer.recordsInFlight.value                        |
|  knowledge-approved-pipeline.add_entries.timeElapsed.count                               |
|  knowledge-approved-pipeline.opensearch.timeElapsed.sum                                  |
|  knowledge-approved-pipeline.opensearch.timeElapsed.count                                |
|  knowledge-approved-pipeline.aws_lambda_processor.lambdaFunctionLatency.sum              |
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.BlockingBuffer.readTimeElapsed.sum                          |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.opensearch.bulkRequestFailed.count                          |
|  knowledge-approved-pipeline.aws_lambda_processor.lambdaFunctionLatency.count            |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.aws_lambda_processor.requestPayloadSize.max                 |
|  knowledge-approved-pipeline.aws_lambda_processor.responsePayloadSize.max                |
|  knowledge-approved-pipeline.aws_lambda_processor.recordsOut.count                       |
|  knowledge-approved-pipeline.BlockingBuffer.readTimeElapsed.max                          |
|  knowledge-approved-pipeline.BlockingBuffer.checkpointTimeElapsed.sum                    |
|  knowledge-approved-pipeline.BlockingBuffer.recordsRead.count                            |
|  jvm.memory.used.value                                                                   |
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.BlockingBuffer.recordsWritten.count                         |
|  knowledge-approved-pipeline.s3.s3ObjectProcessedBytes.sum                               |
|  knowledge-approved-pipeline.recordsProcessed.count                                      |
|  knowledge-approved-pipeline.BlockingBuffer.writeTimeElapsed.count                       |
|  knowledge-approved-pipeline.opensearch.credentialsChanged.count                         |
|  knowledge-approved-pipeline.aws_lambda_processor.responsePayloadSize.avg                |
|  knowledge-approved-pipeline.BlockingBuffer.readTimeElapsed.count                        |
|  knowledge-approved-pipeline.s3.s3ObjectNoRecordsFound.count                             |
|  knowledge-approved-pipeline.aws_lambda_processor.numberOfRequestsFailed.count           |
|  jvm.memory.committed.value                                                              |
|  system.cpu.usage.value                                                                  |
|  knowledge-approved-pipeline.aws_lambda_processor.timeElapsed.count                      |
|  knowledge-approved-pipeline.add_entries.recordsIn.count                                 |
|  knowledge-approved-pipeline.BlockingBuffer.checkpointTimeElapsed.count                  |
|  knowledge-approved-pipeline.s3.s3ObjectsFailed.count                                    |
|  knowledge-approved-pipeline.s3.s3ObjectsEvents.sum                                      |
|  knowledge-approved-pipeline.s3.s3ObjectsThrottled.count                                 |
|  jvm.memory.committed.value                                                              |
|  knowledge-approved-pipeline.aws_lambda_processor.numberOfRequestsSucceeded.count        |
|  knowledge-approved-pipeline.BlockingBuffer.writeTimeElapsed.sum                         |
|  knowledge-approved-pipeline.opensearch.bulkRequestInvalidInputErrors.count              |
|  knowledge-approved-pipeline.opensearch.documentsSuccess.count                           |
|  knowledge-approved-pipeline.opensearch.bulkRequestLatency.count                         |
|  knowledge-approved-pipeline.opensearch.documentErrors.count                             |
|  knowledge-approved-pipeline.add_entries.recordsOut.count                                |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.aws_lambda_processor.responsePayloadSize.count              |
|  knowledge-approved-pipeline.s3.s3ObjectsEvents.count                                    |
|  knowledge-approved-pipeline.opensearch.clientRefreshErrors.count                        |
|  knowledge-approved-pipeline.aws_lambda_processor.recordsIn.count                        |
|  knowledge-approved-pipeline.aws_lambda_processor.responsePayloadSize.sum                |
|  jvm.memory.committed.value                                                              |
|  knowledge-approved-pipeline.opensearch.bulkRequestNotAllowedErrors.count                |
|  knowledge-approved-pipeline.s3.s3ObjectsDeleteFailed.count                              |
|  knowledge-approved-pipeline.opensearch.bulkRequestNumberOfRetries.count                 |
|  system.cpu.count.value                                                                  |
|  knowledge-approved-pipeline.opensearch.bulkRequestServerErrors.count                    |
|  knowledge-approved-pipeline.s3.s3ObjectsSucceeded.count                                 |
|  knowledge-approved-pipeline.source-coordinator.partitionsCompleted.count                |
|  knowledge-approved-pipeline.s3.s3ObjectProcessedBytes.count                             |
|  knowledge-approved-pipeline.s3.s3ObjectSizeBytes.max                                    |
|  knowledge-approved-pipeline.source-coordinator.partitionsCreatedCount.count             |
|  knowledge-approved-pipeline.s3.s3ObjectSizeBytes.sum                                    |
|  knowledge-approved-pipeline.s3.s3ObjectProcessedBytes.max                               |
|  knowledge-approved-pipeline.s3.s3ObjectsDeleted.count                                   |
|  knowledge-approved-pipeline.opensearch.bulkRequestErrors.count                          |
|  knowledge-approved-pipeline.source-coordinator.partitionsAcquired.count                 |
|  jvm.memory.committed.value                                                              |
|  knowledge-approved-pipeline.opensearch.timeElapsed.max                                  |
|  knowledge-approved-pipeline.s3.s3ObjectsNotFound.count                                  |
|  knowledge-approved-pipeline.aws_lambda_processor.requestPayloadSize.avg                 |
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.opensearch.bulkRequestTimeoutErrors.count                   |
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.s3.s3ObjectReadTimeElapsed.max                              |
|  knowledge-approved-pipeline.opensearch.bulkRequestLatency.sum                           |
|  knowledge-approved-pipeline.opensearch.bulkRequestSizeBytes.count                       |
|  knowledge-approved-pipeline.aws_lambda_processor.timeElapsed.max                        |
|  knowledge-approved-pipeline.aws_lambda_processor.timeElapsed.sum                        |
|  knowledge-approved-pipeline.BlockingBuffer.recordsInBuffer.value                        |
|  knowledge-approved-pipeline.aws_lambda_processor.recordsSuccessfullySentToLambda.count  |
|  knowledge-approved-pipeline.s3.s3ObjectSizeBytes.count                                  |
|  knowledge-approved-pipeline.s3.s3ObjectReadTimeElapsed.count                            |
|  knowledge-approved-pipeline.opensearch.dynamicDocumentVersionDroppedEvents.count        |
|  knowledge-approved-pipeline.add_entries.timeElapsed.sum                                 |
|  knowledge-approved-pipeline.s3.s3ObjectsAccessDenied.count                              |
|  jvm.memory.committed.value                                                              |
|  jvm.memory.committed.value                                                              |
|  jvm.memory.used.value                                                                   |
|  knowledge-approved-pipeline.opensearch.documentsVersionConflictErrors.count             |
|  jvm.memory.used.value                                                                   |
|  jvm.memory.used.value                                                                   |
|  jvm.memory.max.value                                                                    |
|  jvm.memory.max.value                                                                    |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.opensearch.bulkRequestNotFoundErrors.count                  |
|  knowledge-approved-pipeline.aws_lambda_processor.lambdaFunctionLatency.avg              |
|  knowledge-approved-pipeline.BlockingBuffer.checkpointTimeElapsed.max                    |
|  jvm.memory.max.value                                                                    |
|  knowledge-approved-pipeline.BlockingBuffer.recordsWriteFailed.count                     |
|  jvm.memory.used.value                                                                   |
|  jvm.memory.committed.value                                                              |
|  knowledge-approved-pipeline.aws_lambda_processor.recordsFailedToSentLambda.count        |
|  knowledge-approved-pipeline.opensearch.documentsSuccessFirstAttempt.count               |
|  jvm.memory.committed.value                                                              |
|  knowledge-approved-pipeline.opensearch.bulkRequestSizeBytes.avg                         |
|  knowledge-approved-pipeline.opensearch.bulkRequestLatency.max                           |
|  knowledge-approved-pipeline.opensearch.PipelineLatency.max                              |
|  knowledge-approved-pipeline.opensearch.bulkRequestLatency.avg                           |
|  knowledge-approved-pipeline.opensearch.bulkRequestSizeBytes.max                         |
|  knowledge-approved-pipeline.opensearch.EndToEndLatency.max                              |
|  knowledge-approved-pipeline.opensearch.PipelineLatency.avg                              |
|  knowledge-approved-pipeline.opensearch.EndToEndLatency.avg                              |
|  computeUnits                                                                            |
+------------------------------------------------------------------------------------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>       aws cloudwatch get-metric-statistics --region us-east-2 --namespace AWS/OSIS --metric-name "<exact name from the list>" --dimensions Name=PipelineName,Value=aep-demo-aries-knowledge --start-time 2026-12-21T16:00:00Z --end-time 2026-12-22T12:00:00Z --period 86400 --statistics Sum --output table
-----------------------------------------
|          GetMetricStatistics          |
+-------+-------------------------------+
|  Label|  <exact name from the list>   |
+-------+-------------------------------+


C:\terraform\aries-terraform-aep-pgsql\environments\dev>
