aws bcm-data-exports list-exports --region us-east-1
set PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform
set AWS_PROFILE=aep-aries
aws --version

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws --version
aws-cli/2.7.32 Python/3.9.11 Windows/10 exe/AMD64 prompt/off

C:\terraform\aries-terraform-aep-pgsql\environments\dev>PATH=C:\Users\s409387\AppData\Local\Programs\Amazon\AWSCLIV2;%PATH%;C:\terraform

C:\terraform\aries-terraform-aep-pgsql\environments\dev>aws bcm-data-exports list-exports --region us-east-1

aws: [ERROR]: SSL validation failed for https://bcm-data-exports.us-east-1.api.aws/ [SSL: CERTIFICATE_VERIFY_FAILED] certificate verify failed: self-signed certificate in certificate chain (_ssl.c:1085)

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
