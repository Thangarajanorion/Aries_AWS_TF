Hi Guru,

Regarding the Dynatrace configuration in ARIES: the connection from ARIES to Dynatrace is timing out. We've confirmed it's a firewall/network block, not a token issue. Your CloudShell test from the ARIES VPC got no connection (HTTP 000 after 10 seconds), while the same test from an AEP laptop gets an immediate response.

Could you please suggest whom we should contact for the firewall configuration? The rule needed is:

Source: ARIES subnets 10.203.0.0/26, 10.203.0.64/26, 10.203.0.128/26 (AWS account 387340471575, us-east-2)
Destination: zwf74280.live.dynatrace.com (Dynatrace SaaS)
Port: TCP 443 (HTTPS), outbound

If there's a ticket or request form for firewall changes, please share the link and I'll raise it.

Thanks,
Christy
