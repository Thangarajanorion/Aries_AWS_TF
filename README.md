Hi team,

The ARIES application in AWS (us-east-2, Esri VPC) needs outbound HTTPS access to Microsoft Entra ID to validate user sign-ins. Connections currently time out during the TLS handshake, which looks like URL/SNI filtering or SSL inspection on the firewall.

Please allow:

Source: 10.203.0.0/26, 10.203.0.64/26, 10.203.0.128/26 (ARIES subnets)
Destination:
login.microsoftonline.com
login.windows.net
graph.microsoft.com
login.botframework.com (only if the Teams bot integration will be used)
Port: TCP 443
SSL inspection: please exclude these destinations from SSL decryption, as the application validates Microsoft's certificates

If outbound internet from AWS must go through a proxy, please share the proxy address and port, and we'll configure ARIES to use it.

Thanks,
Christy
