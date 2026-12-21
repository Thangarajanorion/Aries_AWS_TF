$out = "C:\terraform\corp-ca-bundle.pem"
Get-ChildItem Cert:\LocalMachine\Root, Cert:\CurrentUser\Root | ForEach-Object {
  "-----BEGIN CERTIFICATE-----`n" + [Convert]::ToBase64String($_.RawData, 'InsertLineBreaks') + "`n-----END CERTIFICATE-----"
} | Set-Content -Encoding ascii $out


set AWS_CA_BUNDLE=C:\terraform\corp-ca-bundle.pem
aws bcm-data-exports list-exports --region us-east-1
