# Azure infrastructure Terraform

The GitHub Actions Terraform plan uses the non-sensitive configuration in
`ci.tfvars`. Add an `AZURE_VM_ADMIN_PASSWORD` repository or environment secret
for the Windows VM administrator password; the workflow passes it to Terraform
as `TF_VAR_admin_password`.