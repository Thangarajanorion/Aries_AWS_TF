Please send me an email with these 4 things:
The set of AWS subnets that the connection will originate from.
The names and IPs of the assets on-premises that will receive the connections.
The ports that will be used to make the connections.
Justification for the connection.
Hi team,

Please find below the details for the firewall request between ARIES in AWS and AEP's on-prem systems.

1. AWS subnets the connections will originate from
ARIES runs in the existing VPC in AWS us-east-2 (account 387340471575), connected to AEP's network through the Transit Gateway. The ARIES containers do not have fixed IP addresses, so please allow the full subnet ranges:
- 10.203.0.0/26 (us-east-2a)
- 10.203.0.64/26 (us-east-2b)
- 10.203.0.128/26 (us-east-2c)

2. On-prem assets that will receive the connections
- ServiceNow: <hostname> / <IP address>

3. Ports
- TCP 443 (HTTPS)

4. Justification
ARIES is an AI-assisted incident resolution platform being implemented for AEP. To analyse and resolve incidents, ARIES needs to read and update incidents in ServiceNow (incident records, work notes, configuration items and assignment groups) through the ServiceNow REST API.
All traffic is encrypted (HTTPS), stays on AEP's private network (AWS Transit Gateway to on-prem), and uses a dedicated ServiceNow integration account with least-privilege access.

Return direction (if a separate rule is needed): if ServiceNow is set up to send incident notifications (webhooks) to ARIES, the connection goes from the ServiceNow server above to https://aries.cloud.aep.com (internal load balancer in the same three subnets) on TCP 443.

Dynatrace (separate note): AEP's Dynatrace is SaaS (zwf74280.live.dynatrace.com), not on-prem. ARIES needs outbound HTTPS (TCP 443) from the same three subnets to zwf74280.live.dynatrace.com, through AEP's internet egress path, or through a Dynatrace ActiveGate if AEP prefers. Please let us know which applies.

Could you also confirm whether these connections need an internal CA certificate or a proxy?

Thanks,
Christy
