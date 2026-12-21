# Terraform Azure Network Demonstrator



A non-production Azure network design written in Terraform. It defines a resource group, virtual network, management and application subnets, a security rule, and a route table. I initialized and validated the configuration locally, but did not deploy it because no approved non-production Azure subscription is available.



## What it creates

* An Azure resource group
* One virtual network: `10.50.0.0/16`
* A management subnet: `10.50.1.0/24`
* An application subnet: `10.50.2.0/24`
* A network security group associated with the management subnet
* A route table associated with the application subnet
* Output values for the deployed resource IDs

`203.0.113.0/24` is a documentation-only address range used to illustrate an administrator source network. It is not a real network.

## Files

|File|Purpose|
|-|-|
|`versions.tf`|Pins Terraform and the AzureRM provider.|
|`variables.tf`|Defines configurable names, address ranges, location, and tags.|
|`main.tf`|Defines the Azure network resources and their relationships.|
|`outputs.tf`|Displays useful resource identifiers after deployment.|
|`terraform.tfvars.example`|Shows optional custom variable values.|

## Safe local validation

From this directory, run:

```powershell
\& "$env:USERPROFILE\\TerraForm\\terraform.exe" init
\& "$env:USERPROFILE\\TerraForm\\terraform.exe" fmt -check
\& "$env:USERPROFILE\\TerraForm\\terraform.exe" validate
```

These commands initialize the provider, check formatting, and validate the Terraform configuration. They do not create Azure resources.

## Deployment boundary

Only run `terraform plan` or `terraform apply` after receiving explicit approval to use a personal or approved non-production Azure subscription. Never use an ASSA ABLOY production subscription, credentials, hostnames, or IP addressing in this demonstrator.

