module.rds.aws_db_instance.this: Creation complete after 7m37s [id=db-YJL2K7BCW77I4LWENNW2N4JCEY]
╷
│ Error: creating IAM Role (aep-demo-aries-agentcore-gateway-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 7553c992-2706-4168-8fa9-63c69e740ed1, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-agentcore-gateway-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/btfr8nv6kcvgtxfb0rpcwd5tk for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: btfr8nv6kcvgtxfb0rpcwd5tk
│
│   with module.agentcore_gateway.aws_iam_role.gateway,
│   on ..\..\modules\agentcore_gateway\main.tf line 26, in resource "aws_iam_role" "gateway":
│   26: resource "aws_iam_role" "gateway" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-incident-tools-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: aae50f25-29cf-4d49-85f4-4d898be3f08a, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-incident-tools-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/a9xdxu1k2q8f8ly01uoaqvs0i for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: a9xdxu1k2q8f8ly01uoaqvs0i
│
│   with module.gateway_tools.aws_iam_role.lambda,
│   on ..\..\modules\gateway_tools\main.tf line 14, in resource "aws_iam_role" "lambda":
│   14: resource "aws_iam_role" "lambda" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-bedrock-agent-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 5d597550-2794-49bd-a26c-d4558f9afa97, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-agent-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/5q9pj5c0g63qy474ongfcjvra for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 5q9pj5c0g63qy474ongfcjvra
│
│   with module.iam.aws_iam_role.bedrock_agent_role,
│   on ..\..\modules\iam\bedrock_agent_role.tf line 5, in resource "aws_iam_role" "bedrock_agent_role":
│    5: resource "aws_iam_role" "bedrock_agent_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-execution-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: b4b2193a-fad5-4945-a71d-040c3993940b, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-execution-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/5bsqvzt2ey2lpjq2k9vbjy9lg for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 5bsqvzt2ey2lpjq2k9vbjy9lg
│
│   with module.iam.aws_iam_role.ecs_execution_role,
│   on ..\..\modules\iam\main.tf line 4, in resource "aws_iam_role" "ecs_execution_role":
│    4: resource "aws_iam_role" "ecs_execution_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-backend-task-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 3ef6d440-27d1-4434-9840-1b1313189bf7, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-backend-task-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/61wwutffbovy0lqvjz894pm2q for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 61wwutffbovy0lqvjz894pm2q
│
│   with module.iam.aws_iam_role.ecs_backend_task_role,
│   on ..\..\modules\iam\main.tf line 42, in resource "aws_iam_role" "ecs_backend_task_role":
│   42: resource "aws_iam_role" "ecs_backend_task_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-ecs-frontend-task-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 53f829ec-deaa-499e-9ffb-2b380666a41c, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-ecs-frontend-task-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/ednbisvj9bech5vcno0bb9etr for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: ednbisvj9bech5vcno0bb9etr
│
│   with module.iam.aws_iam_role.ecs_frontend_task_role,
│   on ..\..\modules\iam\main.tf line 60, in resource "aws_iam_role" "ecs_frontend_task_role":
│   60: resource "aws_iam_role" "ecs_frontend_task_role" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-bedrock-kb-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 310762bd-8f63-457c-a952-f723ce58576d, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-bedrock-kb-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/4ikei12ywjt8byvw13szeun1r for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 4ikei12ywjt8byvw13szeun1r
│
│   with module.iam.aws_iam_role.bedrock_kb_role,
│   on ..\..\modules\iam\main.tf line 78, in resource "aws_iam_role" "bedrock_kb_role":
│   78: resource "aws_iam_role" "bedrock_kb_role" {
│
╵
╷
│ Error: creating IAM OIDC Provider: operation error IAM: CreateOpenIDConnectProvider, https response error StatusCode: 403, RequestID: 2e8ec2b0-a9c1-489a-bfe2-de4dc5a26b57, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateOpenIDConnectProvider on resource: arn:aws:iam::387340471575:oidc-provider/oidc.eks.us-east-2.amazonaws.com/id/example with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-5zpgaxoq. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/ccn4g9du2t7offjzrx6xqhj9 for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: ccn4g9du2t7offjzrx6xqhj9
│
│   with module.identity.aws_iam_openid_connect_provider.this,
│   on ..\..\modules\identity\main.tf line 5, in resource "aws_iam_openid_connect_provider" "this":
│    5: resource "aws_iam_openid_connect_provider" "this" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-identity-role): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 90d29c5e-1951-467b-bbb5-50b5b193d469, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-identity-role with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/7goc0uvj8ap5ggenzf6d35xk for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 7goc0uvj8ap5ggenzf6d35xk
│
│   with module.identity.aws_iam_role.identity_role,
│   on ..\..\modules\identity\main.tf line 18, in resource "aws_iam_role" "identity_role":
│   18: resource "aws_iam_role" "identity_role" {
│
╵
╷
│ Error: creating OpenSearch Serverless Security Policy
│
│   with module.opensearch.aws_opensearchserverless_security_policy.encryption,
│   on ..\..\modules\opensearch\main.tf line 24, in resource "aws_opensearchserverless_security_policy" "encryption":
│   24: resource "aws_opensearchserverless_security_policy" "encryption" {
│
│ ID: aep-demo-aries-enc
│ Cause: operation error OpenSearchServerless: CreateSecurityPolicy, , api error AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ aoss:CreateSecurityPolicy on resource: aoss:collection/aep-demo-aries-kb because no identity-based policy allows the aoss:CreateSecurityPolicy action"
│
╵
╷
│ Error: creating OpenSearch Serverless VPC Endpoint
│
│   with module.opensearch.aws_opensearchserverless_vpc_endpoint.this,
│   on ..\..\modules\opensearch\main.tf line 137, in resource "aws_opensearchserverless_vpc_endpoint" "this":
│  137: resource "aws_opensearchserverless_vpc_endpoint" "this" {
│
│ ID: aep-demo-aries-aoss-vpce
│ Cause: operation error OpenSearchServerless: CreateVpcEndpoint, , api error AccessDeniedException: User:
│ arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform:
│ aoss:CreateVpcEndpoint because no identity-based policy allows the aoss:CreateVpcEndpoint action"
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-osi-scheduler-lambda): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: 74bac8e1-2ecb-4606-8f14-caa8289096b7, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-osi-scheduler-lambda with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/e6vl6op1bfvjviobxs4dmhh5e for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: e6vl6op1bfvjviobxs4dmhh5e
│
│   with module.osi_scheduler.aws_iam_role.lambda,
│   on ..\..\modules\osi_scheduler\main.tf line 73, in resource "aws_iam_role" "lambda":
│   73: resource "aws_iam_role" "lambda" {
│
╵
╷
│ Error: creating IAM Role (aep-demo-aries-osi-scheduler-invoke): operation error IAM: CreateRole, https response error StatusCode: 403, RequestID: cb2c3829-7b21-4ab9-8b4f-ef0759e7f8f2, api error AccessDenied: User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: iam:CreateRole on resource: arn:aws:iam::387340471575:role/aep-demo-aries-osi-scheduler-invoke with an explicit deny in a permissions boundary: arn:aws:iam::387340471575:policy/AEPCloudBoundary. Go to https://us-east-1.console.aws.amazon.com/iam/home?region=us-east-1#/authorization-details/7cb10a4yoatbot0mcb8kna8p9 for complete details, or call the GetRequestAuthorizationDetails API with the following authorization id: 7cb10a4yoatbot0mcb8kna8p9
│
│   with module.osi_scheduler.aws_iam_role.scheduler,
│   on ..\..\modules\osi_scheduler\main.tf line 126, in resource "aws_iam_role" "scheduler":
│  126: resource "aws_iam_role" "scheduler" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-agent-runtime): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: a8f45697-8e4f-4923-86aa-d7812f4f7063, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: _LrXrTQYt-I5jVzqkLC5781Vp0aNeHAhp7DBF5ruak1MmK8KAxoByi_hw4c2MJr--0GWJMlxwH1_M0btfPEh4zTWvnPO1eKUTkiDrjaHeWllqlF_5fpHEZYZFIFHVlae97ylqM6GSCuEKN6xTri4k9B287jVsgc9kQiceml7qoh-LL8CVVtCUfenrDknVDde-gIhrRSUB0bJTyEsJ4t7uZVsmVo5gzvAfrlDUmXJZ5HjKXfRrrEEwermc2vxrdVaJvuR2WEjsMyW3wGPs2Cw4PmdMuOeOrmauf00-z_uy-bqL8L_XpnC8LcCCbwRFoNlSOVff2Jo1e9VkVUvIqqr57Y2bKXkWDCUQic1DUvvr8DJdMgxRI4fIwwKXVVDoBrkiqMF6g7vWX2C0CV8oyjmvEEVqg_rBCmXAjMBa_CRm_l_HCh1ewRJjdYbHkuIJTvQsaltA8-FrTO6gTcXamoRVMuc_bEsD_Dr8sFOW_lKjr26IPhhjgp4dqDkLnwncaPksUb3zyis1WboCZrB1clU08_3G3k3wDWNNbkqZk1FFBP_XJFymrxxai0QKJ_yGs82AVI-VHrg3v3tSfH95Rlk_34jhyr59mq0Ds7vWVxLjPa1Rx7zqPn8s7T1E4wL8NC34yRTRopCLE3jgwCzVFFsWzHLpFC7R_65327Zy9sxjdiMXwCwRZdd1CiW6Ad1oPU9opCMI8VWeZujs33OCMV9mY18ps6xv12LXc7rrnojxvv9Owl7xKzsFGTpf3CZGod_29Lb64_ub1gvYatjjpzm_Znv5xdTtkk-4LZafTq4iRsGnOJzG-j4hYvDurTzYoifNhi7c39v7rp5OREVau7gfIIkblP7mz77AFdbbwtbACXiDDK80AJQ0_SeN3IFdlhOEz04YZQI70xUwJtxSJwru_hby6rhaIHlvto-G_hUpGiNReCRjuxeD485MewGC9nZ87B-72A5Bkfij1lPXXEV2oEzZGfkr8jRBJwZBX40-GXWYDahCaZNPRzBSh9mQb6XuEGpJmxI7ZXGn1zCS96wZcBmRD8FbnO0HsQkxNugq6Ve8AJ4V11u9HkSxf1wgI0Opt51mYZDJIRq3NXyF_ziocxN6xvs0wA0wR6bJFoHtSfokucpAK6GgIiqn4yMjV3mf-VOXCI2h-n5kbEeG97dL8b8kRJdL33wFGY1F9uIu_rmekqt0vQa5Vh4REI5fjrLSOKgvYNL9MdJV7bCxoP50tUzES-D_mOVFepyk3-di3gochVklh8gp_WNi3JrqqW6-fOoCqTqOfjd5aLbEyheTglEbmxOdm325H6-QaUnmrhA2hraFoZ6odTnU8njLJ3RN_7dNckmtyhpM_kjgiJ5w1aYvCUmzNMuOLBv-OYfESS6n47P1CjfKdwAQYr5u-bO18zs_3F7Z2xUGbnS6mgYFzcEm_7ghHeq7gGDiCgWAzo0QoIDAkIpUDCqujIM_RKmVooCnr4lG8IeNAQ2w0nxOi38HETNZphFgB6n9guOFrigStJVUjEFa9PwwYEsSZOyVYluOxi6bkRbJA
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-agent-runtime"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.logs): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 73f70342-9ad0-45d0-8676-66b0f916f509, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: f6kYxp_9A30DdFyyZiNZRTkaC-Q7WC24mdQwt5clihQNZBZw5GmzoEVA2oBNOFuEeoTeuZaCZYXcubxqW4nq8kEeGHRqv-WlohncNtzpkJqVtP8_dR_cFBINhyFph3VuQ-ZOfQJNvZBklKbw6P-6jWHWqlao6aplKHkDOWxiGmkLankKhsaN_OfBLqJRMf4BT7Nd5eZ9GVRXxfLlzpcIDuyl8ACE-zd3oSYW7uIRmED2SHhdeRBX48bbWjuwhCDnCfxXWo0tr9RGXkPFXGLfpSr2qq2ewqwATPPzAriDOFAshUW3jD1ZGR1PxAobSIxYHJMgphz5BjN1LS6GC5rdIWs5iX9T4uRyN7MK77pyc7EUibuADMS6YXVT4f7uKEOQvvnVIzT9cn-W0sLdZMHpzGAxDfLeyi0gkPYJvdnGAkZWl1AmMYIsNdCpgLrIJpPqt-Lzo6dgJRYsS03tDaC083oc8QC8BbeOBLcDHury94tpyFLwAetQ9l0enbIldmZuDh9t5Y8SJRbxoUzotTiyGEWBoWq0YA0NxXTo-6XXhMDGAqXxk_zvdsQo-Hg4FntCXsvoCCVbasrl0EYAsYpXChJ5CJMTOTRHYvm1qUbj91igqfu26iRhnfRfBUbBXfGMGz-K4m7RiXA2OtttqpV-Au8POsMzLRfErJdwAtieqdpXS47-JL2sTI_3BAB8mdSpU5pBFg4mV5FIgh-fQnhDVhR4mboP9vKCtRA6_nwvizwoolO7QIJp3gAT9WjdiY6bRHT6BgaqjL6i9XJcCYYn17xjMUR4fVH3EF89kJGV6iAIIDxd2mhkLHgxm7EpBtqMRzDsmhJb5SsxILxggKZorjtwwrxakiJmiqJ0g6rMpiATzilO2dDB08AtNwMhyGoktEKIpSEEY5K8Xnomd-ZkuOZwVvSXLi9sKhhYgIwsr0dFPA3QxJng1J_iRQBW6AD57fwd8PhBUaPbFVRnLSyoGpIEHgKMupFeRmC-WfacR5N_1j6vwNEEyQ7zKL2DDK96GWR4EtWjzXCktAxHGAIRwlpzxcaErMXdKiVPJPAOu3J3NlmVEnxTqXcoSa0fdWWTGKkvji4OkAaak6cQ55NILmvYXM7RKEZcJKVW1bRdOj63Ob8vnOTI7DmAeC9WEZFKmhFlbmQGRxv1gbqEnMqyhJYPqJcz94OBcwOHbMwo_3bczX7MC3J1U3JGAMEK_t998YZoXVyU3sQN44kUUdrL0AWB3vuOWBe--QQWSP-FRW_tpwRxBYsKxs1ajP9HGHaZJYFJBx2uxStZ5rD_XfxSUIuvIbGY83sIPCBnc59kWkwQY6z14QBirdRo8tucZEDkRdXujHBJMNCJrfO68Q6sQuaLRzmDbfZrbAcn6depNbtzEXG4C0-OHQUwmpyoCRW2V3xuIATR0racSIwOM6l29TYMx-MKMv6q-CSkVRFv89raV21bMzzyfUOtwIPMRQ2ufDMMdSa3FelUkO6LbrloeY8ut-_HX1njDiWuUA5OrO3BwSqKh_9cv4bibORl6SQ
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["logs"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.ecr.api): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 4360822a-f3e3-4114-96a0-68fe2e71dcb5, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: Okk49g1TjMmBqWvgwZ6lc7iNHM4yFgbIM34P58PUQl3AJ5GTVUsdZjegHePG_oRPSxjxsu_OWeYg8iqpNZ0ZPxiPRCu3rkd-bZcL6hezV_BqXJyfsmFrgd8RxbwpeLZTOALgSCflRC9x30BhZCNL07AwML9vfpVcuv0ze941EwI0nmIIk8kp2uI3sf2Hlh3BOTJXENAiQ8FrGX2A4GHHYoHIVLy2te4y34tKJ3DoPf16905frK8n1ut6fUzPGA9fc1py5fwfP5pv3hYoVeW8h9lFrf-e7G4afGOX7GyIv1DokQCGW5W0mw1ugm6nslFLnAZWvMoFATVvDaXVai-jBb2CGLqdpS2mkbUWPHDjHzyO8mhkw_u6B5FxY9QvhZdqYtdyCsz-MXzWhfCh6BIQuYMI5AtOOwh9unXwoD2CwgxzTAtnlyT305jKZKGHmRD0KqbW4uTrbS4eplXhjsSyqQdaD4P32dfaTPrlVPsJ0u_ZavCMLxIhwXVv0LfdLHimX5ozpdiAvHgraAC9oKVy7PyvU1nnkieDv8ibedfrjYSoSErSX3XkGwjp7YkCQ6VRjqxZiN-xfCBu-UYszKrHhJEvKgKWGFREAmOZNWwzRYdCmhJUDpByYoc91UJ8x8dIqOZl4_AAjIE39_z8UlOyljkfqgl3i9b-ZOoVSZEXJy1rpxqnJ3qhcMg8y-iyYS6mIyRBqszvs23tS7V8I478-e2W4w46KNiX6gMo03hnJTe79A9wJnMvsG78pho5aTqF6sPMz_e2Ja1EWnbXq3GlmUy1-bXYAQvZODmnn0vNk0ZvByakFNuSol9Wn7Y1VHL8VfyaxMRVIytnarlS7YleNvjnOoGgbKdjdQtKnYiGg6LPmcKYiYAG00z-RYChUwcrWMUsnX5zelXlVwEwHpEfM6ekdB9ry3WtTw7dNy8KXr6ycGv-0l4Slf4cNQMGUHXhTxCCDYILwwCRP4TpMuNO904xnBiCNCXcqsNX5BMYYMPmnqbkIoVjcmYf5dt5cWUh00ne_eyUX2YCx3fGVsfbs6EoKmmC9_vZuPAptztqHzhOEx-uEtqmUMFJVW_EPDxm96-QVnl-N7QK67VIq6sFsnrjJfa91VsMO96VAx9ZplO3Igqp9fzBl01ov4RP8LLvbkhT-jliFYdWc_Hxkmt-s9OkrSwE4Lxpn9rt5wHmTfFsZgLptlnI3WjcvH_KY0fET8BqptKEX6c3mlYoWgeFv7Q6q9TQeVsEb7qhl4rnaxr5Ftd_OXRfRLbwtUraQndCQozyFSHqTKHpDf09mJDpTji4RrFnJNIf1_LujkSu1RhFuouGmcEN-c2AXua3stCebAVRFkygpPBei1dESUYtmh81fZb827_s2UJ9Jl59Xsm_FYr9BytnTNG2Z5ZgctxpEsM_TZ7XX3u6XVL0qLj1SDY6UGtPnJ0-WfsNQPdTCEhiDSPnc9w9PAYLBjBCZxU2J-napxWNR_FLxlUx1rp2NVhQSQFSIdT9mvdA7An7IkWZ4jeVPj4fcTPaeCP3dxXi
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["ecr.api"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.sts): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 6f43cd51-f247-4a5a-82d9-4c487b7aba5f, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: HnX1zTWS0gOgnIhw3qUErqcj2pBOiCSuiPKoimj9NtmT9vuNr41SyiRGVOIEYE9MQeCdWbw-D-IHpa4pmFG4YWAWJvmBu4fxoK-aP2VIdwVABj9EDH0YJdi61rzwG2eYBs3tRSdKb0e6ewunWVAERXbrMVdP882GEHxEZXrhdn35bmRwDRhOw_96jCd7Ldd_unG7iIipyu2GBBcouMxOSy2Ci8YDa5QfLjySqwDTpISE3OO5kkQX6kpaFH7BbrOOjLYTiI565zcfHyLFPHu_Wd4GifxWow-Z6o-b4Qo0QcXw_W2ctUEBhKmdnWdMPhCwxAnlkQDhkoxGkj1ELfodczV_pfI5Qe-SyV2pX3MIvJ_gKuy4z0zWw4qHy03VwrObLZe5HDhd5iclutDUlyXMDMN-OQu-rIP4QI-j0InX7Lambw1RTvkXUHJNhL2-cAXcvcyBCreVehOCr8wekV960TjsIV6zQsTRQQ8P59ctSsKMjUo845BVxfU2qCPiodAsH5ovgMWNq8-GiniFCDxwKGTxhur9LFo0Uj7-geq8xpTMLqD6RGGm-lq4AK_RnS5V_2TLbEQfz6GTyJAFJZ8R4Arj374JQi2gmjPgAI5pvbYnDK7gabtCakcOnA5hJUkiCLjPEJcX2HniLjM8pS8W8T9O0hPRquVuXdWBoiXk2EaGRqn0NeHRMaXFzowcEEs6aVUjfiDQRk6Tj6AdwTbAy4N-JbMld0owVAOcpKxhufYe3b6uUP5gP70FaqikTCpyb5XfqKZjH7YcCHRoRZ73lQ9wTV-kUMLyftWvm0qTPZRvitmE--830kO7Dkn_M0IVveLf5aqp6mIJ6aqNBDjMDq3o7I3rZcpnv-fc-xYDkHAPq73y_Bt5EVq2iZr3_0ydf885PKLGV8uerdSzpzH1uyGN2g9Z0bdRDo35JviZJ7HyslAod5ScO8lB_JXvktcg44J3vJ-GiiTuASOhuSCd5CYHKq8R_loa2ZMwrXeokHkWWWAzUd_IqyZKNGsqR4liG2CprsepWFOOSKeYxuMKDEc634c-UTyo0mvDj30Re9OcfG47NLYKiQ4Xaw_8tfrynL3w4dtPKxDXiT_g8htnaH7W1YQv5XHvX1jIaXn8rjUg4C-2Qk6bApo2deP2WdiySJcBXiYxEOthOXw37W_sSGkiLU-25ro5RVqu6IZBRq-LFLV0RamgMV9DEcsXX6OctdFIguXMu3u8TAJF8U21bUdlF4Uk0b_3Awi0v7iO0GxX7L8XS3YUdGpAig0OCFrDMTN1l_j1-NhSIxLbrwm0TExGT1gYSVAlrv8R4BYirBDegCGPmrKq9s46rORykgXA0PUhSM9OuRkWpYoWcnIJku5t5wwANzov-voUwZKppoScnv31LTrHM80alBDOcm3cB2HyOhjuThPwGpFmNjQp6nuLgvvBbWE8ckg09QEPhdBC01KIQII1CDKMo8Ngb66j6SUTDqsFPr3EV1LqYqBkrrW4f18criPAq8wdis7y_oHEGv8z8Sj2Urjuo_aYxQ
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["sts"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-agentcore.gateway): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 0eb2156a-0a05-43ab-b7d7-7581e5e39ee0, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: QqBGo4NdQXKT6PP93qVeBgvGV-sORmiqnzvCXC-rzUS6V-HOwqNDXrVdQo8ybF-b57iTk99Sn86krZbqXAZnAwl7Hln-hQm57uLowsmx6re_4ysCqDVwpq3w0GHa5PicUR1EU6zPegsqDSMdCEPyGXpei_t9ay_FZ4QSMHujul6wp3KdqBzF_mSHtKwBjyzn2V0pKWUnarRnhE17MgCUx45cMyxDVlVAjz3LDo2EDfgn7VH9UThu2vQ0ZmPhOyQ3TfWdy7lymAsN0-TpHQHNiBzivSISapT10Asb6d74Y96SdMO82X_41UJdvAX-X705nbbAI8mLbq7c8qeKsi-cDZF_gWVHvB1jaGJhcTifsqDn6_dIwWoq1MOCeOByqRIsFNCaMqFD64--jJqmdP-xQCzOCf51vM90WMBP6i8qGyX2YZS3w7LplRo4uZP8fhLe1RAeGsHkf_yRV6DFEzAo2zvCKt94VVTERk-dBfSJCHFeSCd5swXS4wdUexqt7SdcQRbBoad1BGYAyyJrjfQB0rDLewKtyBGrRTkomCfP1zexv0kKJU6ZJhA-VBdzbECuw3BF1_Kr-Tng62aQoZp7bN_hDozYwZ6MKNIb4Hprw9BxTNwZuA3puH75W-QiIEcHyOGfHiLvnvoihWeC5uidSCMITJsDXCkpeFnqFHFg5jHOHE_BFhMfFA1VSbi20PdweM0oZrAaOAeVAN_onGknwjsWIgm-tvvWt7AWJ8WlUtu1fJmor-vycsETrPgwALtDta0vhVRxghfEggbUcIR-Qqsh6uUnOgThJa_xRXINRPukyaNsKbaMVBdQeTNoi__nyEdFL9qIc0WAJkzs8KfcEbOV8t45j_3yEtxcPR-7bplOBfpInViJgVlZgAoQ2qTjNnzOjPrXOZp4XZXpBxa977UAz_pc7vx2HV-oKnJ6M4lSIy4XXLeD9oF8rm8qZG9DvJfFxVOS_9aA_dY4KV4v6qAi5Nwgvtd5AdRBrFgh9d2eiOsvebG-oMDuibDu-tV5013E_jGeZFDkj1JcZaGOkVP0X9S5AYaQCg-30SxO7qcsUB8zwxxxpqQ3_v2SIHjDX-HQVao3HO586_8j0dlXmij5OnF3poxO9rrWyDq8grqfOFqRGE5bNraOqjKXgZ0iMCA1nDdbxf7GYeUe7Xt0vNg4ydpLlthq8Wh4tRIdxHIW6feHWpqHo3sJHWlsE-SpvWxq5mjHQCwJRZQxSn7_w1pf1zyGSLlXsH4YVKcMJ1ZA2SwjQuDT41_5lImbOCnHNtsd8zPcXbiuhmxIv7jctut25YljpHXM7cpjdbusXu-gc5MQ5goA0rCo3jJQpzBsOcNmDKAEBwa6YiB8jwcqJoaJ8ItZGJZkv5fOTzByu4222VIdht3-Zx8UgM_uydda670ESvnqQGM-8ZGghJk6sD7ZXKiu8h_P_8xPVPx2ml1_nfXHHF7jMlPllQiS6JCR9cTyPMwnis76sF1dMxcxnLfGg5SgABiSbGjUmWUfJNxKfIVfl6o3BAatogqaOK-4i4nMb-wLenb-_2k
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-agentcore.gateway"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.kms): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: e2519e87-dae5-426a-9c36-9e0592bb10ef, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: OYehEl3abNMo9ftzMpvWEils3lmtUCIO8cfTbr0PtHixJAdND9ZouFcuWTur9YOMJATMpnVjEDfeU-pVuJLRq_UhtVpFH84CzpkWbPtrD6q3EwXf4Azi7JxrNz0V2GnDcmChFDpBQ9HsbQYg-vHKfmN7OTMDIEk4eCPCNZGTDtS4BCMmxF4WmEeRJ_eWWfLr5mfxoswnrtusB-0s-Ax8MNw5ryvtNE4a3ZFoiKWKX556lWtiNQOuJlmYNOirfhn9tQ-2Tlvc8pCiavLmdPeNw_cDNW3BefyzDwFSL09-4ZPzCtDaeJHvtxmug1piyTyjisleRB-WrS7r9X0T2uPeZaIeScK9ifgfp5o3nhOKTLeyrELD3Fiqy-55yBxUa9k15kzAI5qtXv5cnvyljgQvltRt0x87ElOb340g0fll3NGiH5pt1QgzEbS_zShLHlrFw3ez02JsqwLhfUnN2mD0M8xMW3VaLUj_XPK1Yx-rh-ZLXoUerDN-T7EhM963REpwVS7kN_KZmIDFSfkpryKLtAVxqRMDYSH7w8zM3KG9VeoJK50CkwM-ArQYoCarkNpTl2yYRKQqTPjkmET_WkB0r9gitzo-kjAt1aLogoxTqad-s3R3fCKLBPLqqyomS8YzzJ5YGoCIOyr80Mg3ysDNzzr45a1rVCa9ovIF_45ek1fXmLgZGszsryYFabJtS8w7HoYny-YJBmhd95NDuItRbm6zL4N0wZr135HImZ26Wrl5tQAQye_VQ7_ivgHDO53L7hbd6YVpI6Fy3zsatsfNdpzDJSmC6-Z49nGkbNafeS9HF3tL8fZfM5Q06Rq_moFO2iqTXczoUjWLhqlVGmk5ZsF486YE_Va52S2HOIaTwk2GWk3AoKsdtsVxC6xhpd7bKTy9AYelX5Q_Ie8RVekG8j_2GjCwiEKgcUu20-xojQJapgXyviDm_pUsY3dpkr0H_oMEmguI-KoalQAGTzycZPguSEjPOa_aEtuTucwZ-L213h5Yeec0-67yY8GJu1CINgSLja5kyxrjeAcctOlY5tvraLJn-Us45VoyJNBfgq7XV5JLYaW4NcGDS28SPb2MMbWFmlDwPFyTVjc_4CCFw_Qmk-BUlaHBcxnuQnzhmn27v8KV9sxgy8ZGNipgJQ1IF_r5NEb1_pscmg9fFHQfLlKidyhm5kBSf1knYFQ9yV5ykt2QYngPyRD9R6uCiRmuLEAovuyQ__5O3B7rb96duKV539nWJG2sSL_BK7nV0ssBgkLEwjLPsbSueepnet3JgBb9HCjz3fy7wFlKSJmr4LKhIAlquS_k-qTqmL2MWdsTArqQKbpGgnRjJccGPKfXoG2uWF58tyPS9XWkiDa0YaFIKXcv5tjUzKG_1t0sZjWmiuV3t_bJILxl8wh_NGeN-btAZVDDmoAY9BWBlE6I0e3R2Tzj7rJXyphjlydWqamLAnOeYhLKiT3AI9IzwrAfbrpHKT222uYQS7T-XMGzJZKXjLaYHCJ03fUh_9z0wYvONtH2uupWTeoZ2cWtog
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["kms"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.ecr.dkr): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 7955a133-8475-4ed7-91c9-c78389516b83, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: bg1b5K_2JkUnimSfFoSYaO0Mkx2F0v2vvM48wgmGQUk1blKA-x29Up1z52qvDQzPf7B0wpkaPo1JVjxcelEekfBI3OHknhx1Xq7GmfUvmvVxevDrX7miXN7KYpr9iwAXitKyr5urhlbUgAhO28BeYokVmzp2EzgRt-PD8hGdhRaWYBaLEYdLQeZvBtf2_psjKMD6Tl7RPScetMx7TsZ4a6rOkGKOrLOH95FOWR4OF3knonU6wg6PRDdt-_puvoOY17KrpmgsE-gXXBRpAuTCUellftKtojbIBc4p5W2fldxMF7sugptNPwG7tG_aevQ3bQ32LfTlKaXSIxQtTuxcBNO52xOBLziSKKm9s_ZIEQ9QtQnl_WmzK0_hseoUXAv1AH909VH9WezOatweWNJT6cdxJAbp9tqNd-At--Lt68XOZcJgbzOkBR2tJuxb09a34nkreuFLJpn-qmpAgB4LJ2NVJtBjhFXtGSPck9Q1Tizz5b9vYhx9C7bPUdCdKol7BZ4VmGOl4xJLgSDRQkWtjvfSDyTBues52kWU_5pdI5mc5PEMpm-FZjERUOJNkDnBT2Y2Zocm4dQMEnhuGWAIXzlsOh4buteI_qSW8wwzJ_8skLwQj8Dl0uE_dO65xl0CrpqPZvPgasq76PCr21bgyjWCvGKdt-T10ZvJOpxeqyGCyL_bJdMpKPSqokxe_Rk8cOBUSpL_5zXY5kQK9e0GF-4RLbLFdQHZQzxGds2HGL0D8v7RjpiTY2glcGq_hmoDziEZFR6PbjIe8Xc8Fv5eBUgcjbsFRH4nAbkofiD4jh0xwHxTf3Gpk-1o7Q1wSzp86GecTParCX_kdrGZnkonqqSuPtNKx0ZJqfpq4vraWgYp-oflMZfdU_pFsnlT5B5C5-HOcYd_-ZL0xUFOJX-0T0375fHXC6--MTlPOfbvWpPLIVZzZq-XGymck5wI1ei6rUmGceJk1yjGSWxGpQ2SuLQEvPK6GV5Bj0opMhCFDKaw_Lky2wWztFGK1vXdRrVZKUgnWcK-yMOrBUXp8IzfUBJTpFvmE5_KGp6uhZiE_XMgonC8ydRXYuPt6AXB5602BkPeHKCUFiTJtBShWS7ME0JRl9dDyKiQiZGb3KJjtgO-stHIoYzIFx-iXp1HkJEtFxJLUk1dz_rR6nBhXqYWC4E4JFVWTorMCMAHw45RxxKlHdG5EGtUuALcLtb4aidvzpyqXjx5h232r8cxBITpi-DFe7BrK5LIrrqQOcIB_RoNXCbcr1ZFRnUsUzKcGEFfLoosk9_Z0--hR0OywkoxGkvw5KUMzQeR7Zv3UkBFGU6TtYSsH8pWYG_RUK3Y0sxmXxORtJPDep5l8BJmC23wvkPDkIcDhNHsQ8i7_vW8X7tcO7grXSr90e0yhDnh9IQbeEr9roKthXZrrVbh_K9chN0GbpOHWY6Te8Qkk4EPNmuXONWV8flcFLTvEHbRcxgpB_gFJM7XLvrtTWeyM82TEl6xHpSAmIVsNkYJqh2mOfuocr0gZGUIx2INx97-tyROHg
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["ecr.dkr"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.bedrock-runtime): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: 0a476320-c8c7-48a6-ab77-72ee5a2e6170, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: CsruEa5njrvlrBD-qUKicN-rOqO9Aqt90ZgBcB2QY9B8HZQFNlxgFYro9q1subozMPNAZM5m-iz5A3S4TLs9vKZ2XwuhuCCRY-RHU_P2MQg6kLZtasjuezU9ga8DhyzOZ-Gnqm1Xd7Dm9leGQQt4s-3JW_33N6jaJJ6A377V9DlNKdaTSxuAyWMg4ZeczNGYKEPq25KNwC9hXXlL1kTcWgcESFEHkqq2l9iJmElgZLvOFAaElugyoC-gxxE7jP85xMpAE-DliRQwz5N3Dpugxj-XBcUjMjaCGJmxE9by1JZLd_o7eA00L0GdX-2_WZcwhWs2dUcUWIkkxw0UtqCCLQHpRRwVyfgwQtm4oRp5GB7ico7AfFKz1RUGhlhNbZzQQQTIlbt3bnlt89NQtc6txPPTCXaEBMjuZ_CsCfHx8hM6jPH68zHQpJlnG-vuLYisHmI4MjW8kDygM8lAiNUP8ukbtpPmcs8xnyQ_QYHc9HowiPi1MnzzQM46_fNeIlpv2JnQ49IQ1z2K-f_PotWrWbgwnlbjAXJB7h5WW6wx6QBSZSpOOT4G4cHxnddy_RCiNeauVQrW8m7o-3elLBVlidOmRiOuV2GK3vXAq3xleYaA0ZQwpL0Hdz4OFoqw4nZcVHOoVbWfNtpz_ohvJvHqLsFurFjSVIy8g5gPrUXfg8OsrqyzUTLkhQaYgMqaqWaCdrzAtA8_yFlZPWu2zjRhK67NO9rR_W-PFwIqpvs4JSLD-4bM5rCUjee2J5e2r08sKpiHCPIZ6D2DNkZzdSJKHvSnzqlMmYdgWtwIZ1-qyWVhlPRGb-t5v_D07Bo_hBCkXAceHgmLZ0jYM0n3UazKwlKXHfsbLGhR_IyrcNG8o4H268T9Ixm1d0diKPpVklGJaniKHSeEgDoNwdhyzMxY21_NFamExUrVvkXLhcC-sFWavUyuUhOfSJCGCGllxMWCr8m_So0BZh0Q8DNARsaoutXD9oYRYXVtqdUDjKug8J_TtpHRpenCWwNRmpr1Et4RxY8hfSsRSPuFZYu8wpMFxB8K2__mjYNO-9tDSMMG1vJ3pgKu0MBkUZPBR3xHdb0agwn7SYFqnW3qzQYmoQgLnAx2dBwa0_py__p2uGecyqCJVHn1uP4oTADGaVuBl3HgQzmRVHR-RVA1TUqXT6E83icGV1x3Nce_P3wpRjLdXtL4RMyW9huIgJBjuy9VgJ_o2ctVXqIfXI3cjvOv33UPoQCcmzQ5_DAX_6xZQDLgx95qAKiwhRG6b_DSgC7AGf-7NqfzgIE3oCAwu8xfO_BWRCskl0oCSVdrbixAybh5PKsbTnIr6SebVED9ZZXwQ5zsFPe_omelqb1hB4drewWWSjf0kqOwtEFEo50cXJQKr6Wlu29TRslGfiTzqgRhvr-iHlVlQL72J9Uthf9yK6cOi5grbh8FmoL1tc2Cwd49_xJjsSz425a2L_-x-Hfqe9ZAzmcOeAJ3RmVg5WPax1PJhvUYDJP9Hzh4i_7ItAWptS_KWAdILjjhAiAvLDAnbkdhbvmnOws
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["bedrock-runtime"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵
╷
│ Error: creating EC2 VPC Endpoint (com.amazonaws.us-east-2.secretsmanager): operation error EC2: CreateVpcEndpoint, https response error StatusCode: 403, RequestID: c17307a7-5648-4f48-8188-194ed5670fef, api error UnauthorizedOperation: You are not authorized to perform this operation. User: arn:aws:sts::387340471575:assumed-role/AWSReservedSSO_AWS_Sandbox_Developers_4832c9e0b37fe194/s409387@corp.aepsc.com is not authorized to perform: ec2:CreateVpcEndpoint on resource: arn:aws:ec2:us-east-2:387340471575:vpc-endpoint/* with an explicit deny in a service control policy: arn:aws:organizations::082532381139:policy/o-ni34verpfc/service_control_policy/p-wm9shb2r. Encoded authorization failure message: vMwpoeZ4lhov292_T0sPq5OQmPQSkOt3YKY4im-FZEmeN9hQdEro7VrcFgfTPdyVbftEpi4iFxhas-IS0TCH8A8lQ9kXwZIcEgO1X_qcFVSvHP3VS4lVscio0f3EWKfQ9JOB9z5hgsj5pOa5s5ty3AfC4WbuktJWbC3rRqyWYebpdDfxhn5CSeQ6He-qGXJwbaVyOVAG0bfLZWlf9WuprfyCLBs7PpzFVJ6IUzk2w5qO6g-5JKj7UKybDEcDJAuI4eBjO9GsyA8qzogsBnxyovPB5S3P19xqk9urdtAo8emPnegCcT6VXMzMoWeQamKomll8GVyCROnQ3OTofYOI4mjdxUpLrTUzlmw8HMlP2W-qhCUTe6ew76H3fxyvARYl-DOxult-bSpxJwfT8iajBeoxiy-KvlrawleEyOPGTzLIRyj0OOFyrQKxNM1oxpogeICGQQGnUgq8vsFWbeILtQz5U_8QQLugSY1nBdi42NQ5mcZnzZ1I6O2aIKuV0ubUCce8wNKeL2NkM8ClKVIUWzwUzT__7LHdYOnLJTDKK2lXlfmnaYLgfQTwyXKTKtPlDOLiwG6iuJIfaaQJyd0VGm3RosEeavSfBUkxdSNSz7jxx6-KBNpTxr3Tq5QM2HIGYoX7riXOcXLYi9GyyKKEVzxABp0NXjRZVw1ZLs0LnsQTaDhjsIueFWKHN-E42H8v7xnCiAM1S43UeJgtvMbmpj4azX_R4wYWx1UjrU84fDII8pe7h2ngvqK62_VhJJX-Bs34CkZ7b5Lird2-uNx3Vor-2wja19zzp-mkawcxeluDZMVxyKX2iajIPtzWGhYPK0LmkPZjUlrjRapVdOTAya9bbZhTye0MnFKDbdO1H0Uw-TylpN3_R7McFOimq_wjYAcvjXRJ1rCJJHqYP1iNHAXotKvkPyIk7vYy1C_YXHYNTBwuQrgH0OHRWtoFUO4FXUChGpvAlqVlVPkIQ95zeP3SKv1UoHA-GY2SjZ9_fRpkM8L8g_XKn4EEAELeGCuxCj1Q53O0QjzCVZBo3X6-cO9xKDktb_FY6uDoe1zSVbs4JHdLZoqFA5pHRcOfqLArz60B-R54mXtV6561hd6DvF5enwlJj2Za-fYg2fzgmmCrHynDOEs5uEGRLLERvUv0vJrUUG-8t622nSgSXjmqj9QRuhxEbiG8SWG6NjXSZcTYEsTcw90VZn_Bx7W7-xr6uk8n-Abu_jDaKJ-ArhSHY_PFdzb3j_de5-XpHKir_VpL6Glv_VMR2HdhJPUmpG46iWDjbeFpleSQ3oBnlsjL-rB97jBoVoP85aF14LgAAPejdTnMtB6vzEbY8aa94VkTlk30ZRmcdp6GI9qMB4KMxAdwr_7hnPbpVR2T4MTMGd4XWIjTDQ-YGWSxu8-2I3joDhmfhcGOqYF8iPbFVu5IpsWohyWrmEOKwIfcyxVCVO8KF7E8yYEzPeVPVg5aj2ErMscK0qhIqjBKniZr_ber9nm7dECYDxLnXMZssZGssAJBshVVL809TKbtwxaOr39hHTRsiQ
│
│   with module.vpc_endpoints.aws_vpc_endpoint.interface["secretsmanager"],
│   on ..\..\modules\vpc_endpoints\main.tf line 40, in resource "aws_vpc_endpoint" "interface":
│   40: resource "aws_vpc_endpoint" "interface" {
│
╵

C:\terraform\aries-terraform-aep-pgsql\environments\dev>
