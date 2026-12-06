# Azure infrastructure Terraform

Terraform loads non-sensitive configuration from the tracked `terraform.tfvars`.
Do not store secrets in that file. Add an `ADMIN_PASSWORD` repository or
environment secret for the Windows VM administrator password; the workflow
passes it to Terraform as `TF_VAR_admin_password`.