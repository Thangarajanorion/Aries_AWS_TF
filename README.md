Several of the values on that screen are defaults or examples for Azure and need changing. Fill it in like this:

Field	Value	Why
Storage Provider	AWS S3	✅ already right
S3 Bucket	aep-demo-aries-cost-export	✅ already right
Object-Key Prefix	report	The prefix the AWS export writes to
Export Prefix	aries-cost-usage-export/data	The folder under report/ that holds the data files
Export Format	Parquet (.parquet)	✅ matches the export
Resource Group Filter	empty (delete rg-prod-ai, rg-prod-core if they're actually filled in)	Resource groups are an Azure concept. With a value, everything could be filtered out → $0
Source Currency	USD	AWS bills in USD, not INR
Target Currency	USD	
Conversion Rate	1	USD → USD. The current 0.01183 is an INR rate and would shrink every amount
Data Path	leave the default (data/focus)	Local reference only, not used for S3

Then Save Changes → Test Connection → open the cost page in Month view.
