cd C:\terraform\aries-terraform-aep-pgsql\modules\iam
copy backend_bedrock.tf backend_bedrock.tf.bak
copy /Y "%USERPROFILE%\Downloads\backend_bedrock.tf" backend_bedrock.tf


notepad variables.tf


variable "additional_inference_profile_ids" {
  description = "Extra Bedrock inference profiles the backend may call (approved by AEP)"
  type        = list(string)
  default     = ["us.openai.gpt-5.6-terra", "us.openai.gpt-5.6-luna"]
}



cd C:\terraform\aries-terraform-aep-pgsql\environments\dev
terraform validate
terraform plan -var-file=aep.tfvars -target=module.iam -out=iam.tfplan
terraform show -no-color iam.tfplan | findstr /c:"will be" /c:"must be replaced" /c:"inference-profile" /c:"foundation-model" /c:"Plan:"
