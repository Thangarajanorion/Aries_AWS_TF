Subject: Firewall request – ARIES (AWS) ↔ on-prem ServiceNow and Dynatrace

Hi team,

ARIES is now deployed in AWS (us-east-2) at https://aries.cloud.aep.com and needs to communicate with the on-prem ServiceNow and Dynatrace. Traffic from AWS to on-prem is currently blocked, so could you please open the following rules?

1. AWS → On-prem (ARIES calls the ServiceNow and Dynatrace APIs)

Source: 10.203.0.0/26, 10.203.0.64/26, 10.203.0.128/26 (ARIES subnets)
Destination: ServiceNow server, Dynatrace server (please confirm hostnames/IPs)
Port: TCP 443 (HTTPS)

2. On-prem → AWS (ServiceNow and Dynatrace send alerts/webhooks to ARIES)

Source: ServiceNow server, Dynatrace server
Destination: aries.cloud.aep.com (internal load balancer internal-aep-demo-aries-alb-386754273.us-east-2.elb.amazonaws.com)
If your firewall needs IP ranges: 10.203.0.0/26, 10.203.0.64/26, 10.203.0.128/26. The load balancer IPs (currently 10.203.0.56, 10.203.0.74, 10.203.0.154) can change, but always stay within these ranges.
Port: TCP 443 (HTTPS)

Could you also please confirm:

The hostnames/IPs and ports of the ServiceNow and Dynatrace servers ARIES should connect to
Whether an internal CA certificate or a proxy is needed for these connections

Thanks,
Christy
