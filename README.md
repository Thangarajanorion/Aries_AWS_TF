Hi,

We're connecting to the Dynatrace cloud instance because that's the Dynatrace URL (zwf74280.live.dynatrace.com) and API token we were given for the ARIES integration. ARIES only needs read-only API access (problems, entities, metrics, events), so there's no specific requirement for the cloud instance.

We've confirmed the connection is blocked within the AEP network. The ARIES subnets route all outbound traffic through the AEP Transit Gateway (tgw-02ac34f9cf5cc3667), and the connection to Dynatrace times out from the ARIES VPC, while it works from an AEP laptop.

Sunil, Damien: could you please confirm whether we should use the cloud instance or the AEP on-prem Dynatrace for ARIES? If on-prem is preferred, please share the on-prem URL and an API token from that instance, and I'll update the firewall request accordingly.
