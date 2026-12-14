powershell -command "Get-Content iam\main.tf | Select-Object -Skip 94 -First 30"

Hi Guru,

Please find below the details for the firewall request between ARIES in AWS and the on-prem ServiceNow and Dynatrace.

1. AWS subnets the connections will originate from
ARIES runs in the existing Esri VPC in us-east-2 (account 387340471575). The ARIES containers do not have fixed IPs, so please allow the full subnet ranges:
- 10.203.0.0/26 (us-east-2a)
- 10.203.0.64/26 (us-east-2b)
- 10.203.0.128/26 (us-east-2c)

2. On-prem assets that will receive the connections
- ServiceNow: <hostname> / <IP>
- Dynatrace: <hostname> / <IP>

3. Ports
- TCP 443 (HTTPS) for both ServiceNow and Dynatrace.

4. Justification
ARIES is an AI-assisted incident resolution platform being implemented for AEP. To analyse and resolve incidents, it needs to:
- read and update incidents in ServiceNow (create, view and update incident records and work notes) through the ServiceNow REST API, and
- read monitoring data (problems, events and metrics) from Dynatrace through the Dynatrace API.
All traffic is encrypted (HTTPS), stays on AEP's private network (AWS Transit Gateway to on-prem), and uses dedicated service accounts with least-privilege access.

Return direction (if a separate rule is needed): ServiceNow and Dynatrace also send incident and alert notifications (webhooks) to ARIES at https://aries.cloud.aep.com (internal load balancer in the same three subnets), on TCP 443. Source: the ServiceNow and Dynatrace servers above.

Could you also confirm whether these connections need to go through a proxy, or need an internal CA certificate?

Thanks,
Christy


aws ec2 describe-subnets --region us-east-2 --subnet-ids subnet-0ead5c457a155d8c1 subnet-07c2722ae346deedc subnet-00b91cc1c13e3e4f9 --query "Subnets[].\modules>aws ec2 describe-subnets --region us-east-2 --subnet-ids subnet-0ead5c457a155d8c1 subnet-07c2722ae346deedc subnet-00b91cc1c13e3e4f9 --query "Subnets[].[CidrBlock,AvailabilityZone]" --output table
-----------------------------------
|         DescribeSubnets         |
+------------------+--------------+
|  10.203.0.128/26 |  us-east-2c  |
|  10.203.0.64/26  |  us-east-2b  |
|  10.203.0.0/26   |  us-east-2a  |
+------------------+--------------+



