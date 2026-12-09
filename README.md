# Azure Windows VM Infrastructure

This Terraform project creates a Windows Server virtual machine in Azure
and its supporting network infrastructure.

The configuration is designed to be easy to reuse: Terraform modules create
each Azure resource, while `terraform.tfvars` supplies the environment values.

## What is created

The project creates the following Azure resources:

- One resource group
- One virtual network
- One subnet
- One standard static public IP address
- One network security group
- One network interface
- One Windows Server 2022 virtual machine

The network uses `10.0.0.0/16`, and the VM subnet uses `10.0.1.0/24` by
default. The NSG allows inbound RDP (TCP port `3389`) only from the CIDRs
listed in `allowed_rdp_cidrs`. With the sample values, RDP access is limited
to `202.173.125.191/32`.

```mermaid
flowchart LR
    Internet[Internet] --> PIP[Static public IP]
    PIP --> NIC[Network interface]
    NIC --> VM[Windows Server 2022 VM]
    NIC --> NSG[Network security group]
    NIC --> Subnet[Subnet 10.0.1.0/24]
    Subnet --> VNet[Virtual network 10.0.0.0/16]
    VM --> RG[Resource group]
    VNet --> RG
```

## Repository layout

```text
.
|-- main.tf                  # Connects modules and defines resource dependencies
|-- provider.tf              # AzureRM provider and OIDC settings
|-- backend.tf               # Azure Storage remote state backend
|-- variables.tf             # Input variable declarations
|-- terraform.tfvars         # Non-sensitive environment configuration
|-- outputs.tf               # Values returned after deployment
|-- .github/workflows/
|   `-- terraform.yml        # Pull request planning and manual deployment workflow
`-- modules/
    |-- resource_group/
    |-- vnet/
    |-- subnet/
    |-- public_ip/
    |-- nsg/
    |-- nic/
    `-- vm/
```

Each module has a single responsibility:

| Module | Purpose |
| --- | --- |
| `resource_group` | Creates the Azure resource group |
| `vnet` | Creates the virtual network |
| `subnet` | Creates the subnet inside the virtual network |
| `public_ip` | Creates a Standard SKU static public IP |
| `nsg` | Creates RDP allow rules for the configured source CIDRs |
| `nic` | Connects the VM to the subnet, public IP, and NSG |
| `vm` | Creates the Windows Server 2022 virtual machine |

## Prerequisites

Install the following tools:

- [Terraform](https://developer.hashicorp.com/terraform/install) 1.9 or newer
- [Azure CLI](https://learn.microsoft.com/cli/azure/install-azure-cli)
- Access to an Azure subscription
- Permission to create resource groups and virtual network, network, and VM
  resources

Verify that Terraform and Azure CLI are available:

```powershell
terraform version
az version
```

## Run locally

1. Sign in to Azure:

   ```powershell
   az login
   az account set --subscription "<subscription-id-or-name>"
   ```

2. Review or change the non-sensitive values in `terraform.tfvars`.

3. Initialize Terraform. The Azure Storage account and container configured in
   `backend.tf` must already exist, and your Azure identity must have the
   **Storage Blob Data Contributor** role on the container:

   ```powershell
   terraform init
   ```

   On the first initialization, use `terraform init -migrate-state` to copy
   any existing local state into Azure Storage.

4. Supply the VM administrator password through an environment variable.
   Never add the password to `terraform.tfvars` or commit it to Git:

   ```powershell
   $env:TF_VAR_admin_password = "<strong-password-at-least-12-characters>"
   ```

   In Bash or GitHub Actions environments, use:

   ```bash
   export TF_VAR_admin_password="<strong-password-at-least-12-characters>"
   ```

5. Validate the configuration:

   ```powershell
   terraform fmt -check -recursive
   terraform validate
   ```

6. Preview the deployment:

   ```powershell
   terraform plan
   ```

7. Create the resources:

   ```powershell
   terraform apply
   ```

8. Read the deployment outputs:

   ```powershell
   terraform output
   terraform output -raw vm_public_ip
   ```

To remove all resources managed by this configuration:

```powershell
terraform destroy
```

## Configuration

The values in `terraform.tfvars` are loaded automatically. Most values can
be changed to customize the deployment.

| Variable | Example | Description |
| --- | --- | --- |
| `rg_name` | `rg-windows-vm-dev` | Azure resource group name |
| `location` | `Central India` | Azure region |
| `vnet_name` | `vnet-production` | Virtual network name |
| `vnet_address_space` | `["10.0.0.0/16"]` | Virtual network CIDR |
| `subnet_name` | `snet-web` | Subnet name |
| `subnet_address_prefix` | `["10.0.1.0/24"]` | Subnet CIDR |
| `vm_name` | `vm-windows-dev` | Windows VM name |
| `vm_size` | `Standard_D2lds_v6` | Azure VM size |
| `vm_zone` | `3` | Availability zone |
| `admin_username` | `azureadmin` | Windows administrator username |
| `admin_password` | Environment variable | Sensitive password; at least 12 characters |
| `allowed_rdp_cidrs` | `["203.0.113.10/32"]` | Public IPv4 CIDRs allowed to use RDP |
| `tags` | See `terraform.tfvars` | Tags added to tagged Azure resources |

Important: `allowed_rdp_cidrs` should contain only trusted public IP addresses
or networks. Avoid `0.0.0.0/0` for RDP.

## Outputs

After a successful apply, Terraform exposes:

| Output | Description |
| --- | --- |
| `resource_group_name` | Resource group name |
| `resource_group_id` | Resource group resource ID |
| `resource_group_location` | Resource group region |
| `vnet_name` | Virtual network name |
| `vnet_id` | Virtual network resource ID |
| `subnet_name` | Subnet name |
| `subnet_id` | Subnet resource ID |
| `vm_id` | Virtual machine resource ID |
| `vm_public_ip` | Public IP address assigned to the VM |

## GitHub Actions workflow

The workflow in `.github/workflows/terraform.yml` uses GitHub OIDC federation
and does not require storing an Azure client secret.

Before running it, configure these GitHub repository secrets:

| Secret | Purpose |
| --- | --- |
| `AZURE_CLIENT_ID` | Azure application (client) ID |
| `AZURE_TENANT_ID` | Microsoft Entra tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Azure subscription ID |
| `ADMIN_PASSWORD` | Windows VM administrator password |

The `ADMIN_PASSWORD` secret is passed to Terraform as
`TF_VAR_admin_password`. It must contain at least 12 characters.

The backend location is configured in `backend.tf`, and the workflow
authenticates to it with OIDC and Microsoft Entra ID.
Grant its Azure identity **Storage Blob Data Contributor** on the state
container, in addition to the permissions required to manage the deployed
infrastructure.

To destroy the resources managed by this state, open **Actions** in GitHub,
select **Terraform Destroy**, and run it from `main` with confirmation set to
`yes`. The workflow creates and applies a destroy plan. This does not delete
the separate storage account or container holding the Terraform state.

Workflow behavior:

- Pull requests to `main` run format, initialization, validation, and plan.
- `workflow_dispatch` runs the same checks and applies the saved plan only
  when it is started from the `main` branch.
- Automatic push deployments are currently commented out; push-based deployment
  can be enabled by uncommenting the `push` trigger.

The Azure identity must have the permissions required to create and manage the
resources in this project and permission to read/write the Terraform state.

## Useful Azure commands

Find the public IP:

```powershell
terraform output -raw vm_public_ip
```

Open an RDP connection from Windows:

```powershell
mstsc /v:<public-ip>
```

Sign in with `admin_username` and the password supplied through
`TF_VAR_admin_password` or the GitHub `ADMIN_PASSWORD` secret.