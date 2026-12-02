C:\terraform\aries-terraform-aep-pgsql\environments\dev>nslookup secretsmanager.us-east-2.amazonaws.com
Server:  dns1-anycast.aepsc.com
Address:  10.1.10.1

Non-authoritative answer:
Name:    secretsmanager.us-east-2.amazonaws.com
Addresses:  18.217.171.6
          18.217.229.233
          52.15.218.225


C:\terraform\aries-terraform-aep-pgsql\environments\dev>nc -zv -w 5 api.ecr.us-east-2.amazonaws.com 443
'nc' is not recognized as an internal or external command,
operable program or batch file.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>openssl s_client -connect bedrock-runtime.us-east-2.amazonaws.com:443 -servername bedrock-runtime.us-east-2.amazonaws.com </dev/null 2>/dev/null | grep -E "subject=|issuer=|Verify return code"
The system cannot find the path specified.

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
