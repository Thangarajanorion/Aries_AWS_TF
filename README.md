C:\Users\s409387>set AWS_PROFILE=aep-aries

C:\Users\s409387>aws sts get-caller-identity
{
    "UserId": "AROAVUL2KRUL2GVZMJXS2:s409387@corp.aepsc.com",
    "Account": "387340471575",
    "Arn": "arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com"
}


C:\Users\s409387>aws rds describe-db-instances --region us-east-2 --query "DBInstances[?starts_with(DBInstanceIdentifier,'aep-demo-aries')].[Endpoint.Address,MasterUserSecret.SecretArn]" --output text
aep-demo-aries-db.casy8urznjvo.us-east-2.rds.amazonaws.com      arn:aws:secretsmanager:us-east-2:387340471575:secret:rds!db-e25937a3-6892-4e10-9ad1-4f991acd832d-12uVmY


C:\Users\s409387>
