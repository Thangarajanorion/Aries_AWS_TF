pip3 install --user awscurl >/dev/null 2>&1

EP=https://0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com

~/.local/bin/awscurl --service aoss --region us-east-2 "$EP/aep-demo-aries-kb-idx/_count"

~/.local/bin/awscurl --service aoss --region us-east-2 "$EP/aries-incidents-idx/_count"

 
In CloudShell, click Actions → Create VPC environment. Choose VPC vpc-0bee26f8fe1b724b8, one of the ARIES subnets (for example subnet-0ead5c457a155d8c1), and security group sg-0f89944db9f3b678d.
 
