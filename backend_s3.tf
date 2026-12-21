 
 	 
Ln 24, Col 5	String Like Operator With ARN Condition Keys:
Use the operator type ARN, String instead of operator string for the condition key aws:SourceArn
 
 
"aws:SourceArn": [

						"arn:aws:cur:us-east-1:387340471575:definition/*",

						"arn:aws:bcm-data-exports:us-east-1:387340471575:export/*"

					]
 
 
{

	"Version": "2012-10-17",

	"Statement": [

		{

			"Sid": "EnableAWSDataExportsToWriteToS3AndCheckPolicy",

			"Effect": "Allow",

			"Principal": {

				"Service": [

					"bcm-data-exports.amazonaws.com",

					"billingreports.amazonaws.com"

				]

			},

			"Action": [

				"s3:PutObject",

				"s3:GetBucketPolicy"

			],

			"Resource": [

				"arn:aws:s3:::aep-demo-aries-cost-export",

				"arn:aws:s3:::aep-demo-aries-cost-export/*"

			],

			"Condition": {

				"StringLike": {

					"aws:SourceAccount": "387340471575",

					"aws:SourceArn": [

						"arn:aws:cur:us-east-1:387340471575:definition/*",

						"arn:aws:bcm-data-exports:us-east-1:387340471575:export/*"

					]

				}

			}

		},

		{ 

			"Sid": "BlockOutsidePolicyEdits",

            "Effect": "Deny",

            "Principal": "*",

            "Action": [

                "s3:DeleteBucketPolicy",

                "s3:PutBucketAcl",

                "s3:PutObjectAcl",

                "s3:PutBucketPolicy",

                "s3:PutEncryptionConfiguration"

            ],

            "Resource": [

                 "arn:aws:s3:::aep-demo-aries-incidents-bucket/*",

                 "arn:aws:s3:::aep-demo-aries-incidents-bucket"

            ],

            "Condition": {

                "StringNotEquals": {

                    "aws:PrincipalOrgID": "o-ni34verpfc"

                }

            }

        },

        {

            "Sid": "DenyInsecureConnections",

            "Effect": "Deny",

            "Principal": "*",

            "Action": "s3:*",

            "Resource": [

                "arn:aws:s3:::aep-demo-aries-incidents-bucket/*",

                "arn:aws:s3:::aep-demo-aries-incidents-bucket"

            ],

            "Condition": {

                "Bool": {

                    "aws:SecureTransport": "false"

                }

            }

		}

	]

}
 
