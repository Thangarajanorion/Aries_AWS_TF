aws bcm-data-exports list-exports --region us-east-1 --query "Exports[].[ExportName,ExportStatus.StatusCode]" --output table


Hi Guru, could you please create the AWS cost export for ARIES OpsCost? Billing → Data Exports → Create: type FOCUS 1.0 (with AWS columns), name aries-cost-usage-export, existing bucket aep-demo-aries-cost-export, prefix report, Parquet, overwrite. The bucket policy already allows the export service to write. If the console offers to update the bucket policy, please don't, and let me know instead. Thanks!
