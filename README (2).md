Run it from a CloudShell VPC environment

1. Create the VPC environment: in CloudShell, click Actions (top right) → Create VPC environment:

Name: aries-vpc
VPC: Esri-Sb_VPC (vpc-0bee26f8fe1b724b8)
Subnet: esri-sb_Private_1 (subnet-0ead5c457a155d8c1)
Security group: one that allows outbound HTTPS (the default group usually does; or the ARIES ECS backend group)

A new tab opens for that environment.

2. Check you're inside the VPC:

bash
hostname -I

It should show a 10.203.0.x address.

3. Recreate the script there: VPC environments don't share files with the normal CloudShell, so paste the printf … one-line command again, then:

bash
python3 -m py_compile create_index.py && echo "Script OK"
python3 create_index.py

4. If it still says 403, check how the name resolves inside the VPC:

bash
python3 -c "import socket; print(socket.gethostbyname_ex('0r09ws8b3k6na7y663cj.us-east-2.aoss.amazonaws.com'))"

Public addresses there mean the VPC's DNS
