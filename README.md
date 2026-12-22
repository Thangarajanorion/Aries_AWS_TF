curl -s -o /dev/null -m 10 -w "HTTP %{http_code} in %{time_total}s\n" https://zwf74280.live.dynatrace.com/api/v2/problems || echo "BLOCKED - no connection"
HTTP 000 in 10.002578s
BLOCKED - no connection
1 Like reaction.
$ aws osis stop-pipeline --region us-east-2... by Guru A Prasad
Guru A Prasad
7:35 PM
$ aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-knowledge --query "Pipeline.Status" --output text
STOPPING
~ $ aws osis stop-pipeline --region us-east-2 --pipeline-name aep-demo-aries-incidents --query "Pipeline.Status" --output text
STOPPING
1 Like reaction.
aws bcm-data-exports list-exports --region ... by Guru A Prasad
Guru A Prasad
7:36 PM
aws bcm-data-exports list-exports --region us-east-1 --query "Exports[].[ExportName,ExportStatus.StatusCode]" --output table
----------------------------------------
|              ListExports             |
+--------------------------+-----------+
|  aries-cost-usage-export |  HEALTHY  |
+--------------------------+-----------+
$ nslookup zwf74280.live.dynatrace.com ba... by Guru A Prasad
Guru A Prasad
7:36 PM
$ nslookup zwf74280.live.dynatrace.com
bash: nslookup: command not found
there is already a aries-cost-usage-export by Guru A Prasad
Guru A Prasad
7:40 PM
there is already a aries-cost-usage-export
has context menu


has context menu
