Storage Backend

Where the FOCUS cost export is read from — Azure Blob, AWS S3, or Google Cloud (BigQuery export).

Storage Provider

AWS S3
S3 Bucket
my-cost-exports-bucket
S3 bucket is required when storage provider is AWS S3.

Object-Key Prefix (under bucket)
Treated as a prefix under the S3 bucket above.

cost-exports
Export File Location

Path and filename of the FOCUS export under the month folder.

Export Prefix
Folder prefix; the month-folder (YYYYMM01-YYYYMMDD) is appended automatically.

exports/focus
Export Format
Format of the export files; chunk filenames are discovered automatically.


Parquet (.parquet)
Resource Group Filter
Comma-separated resource group names to include; leave blank to include all.

rg-prod-ai, rg-prod-core
Currency & Data Path

Currency conversion used when displaying cost analytics.

Source Currency

INR
Target Currency

USD
Conversion Rate
0.01183
Data Path
Optional local/relative path reference for the import.

data/focus
Unsaved changes

Discard

Save Changes

Test ConnectionTests the last saved settings (read-only). Save first to check new changes.
