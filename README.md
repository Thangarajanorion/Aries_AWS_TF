We're connecting to the Dynatrace cloud instance because that's the Dynatrace URL (zwf74280.live.dynatrace.com) and API token we were given for the ARIES integration. ARIES only needs read-only API access (problems, entities, metrics, events), so there's no specific requirement for the cloud instance.

Sunil, Damien (in CC): could you please confirm whether we should use the cloud instance or the AEP on-prem Dynatrace for ARIES?


aws ec2 describe-route-tables --region us-east-2 --filters Name=association.subnet-id,Values=subnet-0ead5c457a155d8c1 --query "RouteTables[].Routes[?DestinationCidrBlock=='0.0.0.0/0'].[TransitGatewayId,NatGatewayId,GatewayId]" --output text

aws ec2 describe-route-tables --region us-east-2 --filters Name=vpc-id,Values=vpc-0bee26f8fe1b724b8 --query "RouteTables[].{Table:RouteTableId,Main:Associations[0].Main,Subnets:Associations[].SubnetId,Routes:Routes[].[DestinationCidrBlock,DestinationPrefixListId,TransitGatewayId,NatGatewayId,GatewayId,VpcEndpointId]}" --output json


:\terraform\aries-terraform-aep-pgsql>aws ec2 describe-route-tables --region us-east-2 --filters Name=vpc-id,Values=vpc-0bee26f8fe1b724b8 --query "RouteTables[].{Table:RouteTableId,Main:Associations[0].Main,Subnets:Associations[].SubnetId,Routes:Routes[].[DestinationCidrBlock,DestinationPrefixListId,TransitGatewayId,NatGatewayId,GatewayId,VpcEndpointId]}" --output json
[
    {
        "Table": "rtb-0a6c50d12be3ba392",
        "Main": true,
        "Subnets": [],
        "Routes": [
            [
                "10.203.0.0/24",
                null,
                null,
                null,
                "local",
                null
            ],
            [
                "10.0.0.0/8",
                null,
                "tgw-02ac34f9cf5cc3667",
                null,
                null,
                null
            ],
            [
                "0.0.0.0/0",
                null,
                "tgw-02ac34f9cf5cc3667",
                null,
                null,
                null
            ],
            [
                null,
                "pl-7ba54012",
                null,
                null,
                "vpce-0e27de5b7e888940b",
                null
            ]
        ]
    },
    {
        "Table": "rtb-012b48c42871a6359",
        "Main": null,
        "Subnets": [],
        "Routes": [
            [
                "10.203.0.0/24",
                null,
                null,
                null,
                "local",
                null
            ],
            [
                "0.0.0.0/0",
                null,
                "tgw-02ac34f9cf5cc3667",
                null,
                null,
                null
            ]
        ]
    }
]


C:\terraform\aries-terraform-a
