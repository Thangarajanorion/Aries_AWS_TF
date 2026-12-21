C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws --version
aws-cli/2.7.32 Python/3.9.11 Windows/10 exe/AMD64 prompt/off

C:\terraform\aries-terraform-aep-pgsql\environments\dev>PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bcm-data-exports list-exports --region us-east-1

aws: [ERROR]: SSL validation failed for https://bcm-data-exports.us-east-1.api.aws/ [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1085)

C:\terraform\aries-terraform-aep-pgsql\environments\dev>set AWS_CA_BUNDLE=C:\terraform\corp-ca-bundle.pem

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bcm-data-exports list-exports --region us-east-1

aws: [ERROR]: An error occurred (AccessDeniedException) when calling the ListExports operation: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: bcm-data-exports:ListExports on resource: arn:aws:bcm-data-exports:us-east-1:387340471575:/ListExports because no identity-based policy allows the bcm-data-exports:ListExports action

C:\terraform\aries-terraform-aep-pgsql\environmen
