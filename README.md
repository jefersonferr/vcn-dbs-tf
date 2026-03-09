# VCN for Database Systems Terraform (OCI)

Terraform infrastructure-as-code project to provision a **Virtual Cloud
Network (VCN)** and **subnets for database workloads** in **Oracle Cloud
Infrastructure (OCI)**.

This repository provides a simple and reusable Terraform stack to create
the foundational networking required for deploying database systems in
OCI, such as:

-   Oracle Base Database Service
-   MySQL Database Service
-   Autonomous Database (private endpoint)
-   Custom database workloads on Compute

The stack is designed to be used with **OCI Resource Manager** or the
**Terraform CLI**.

------------------------------------------------------------------------

# Architecture

    VCN (/16)
    │
    ├── Management Subnet (/24) - Public
    │   └── Used for bastion hosts, admin tools, or management instances
    │
    └── Database Subnet (/24) - Private
        └── Used for database systems

### Key Components

-   VCN
-   Management Public Subnet
-   Database Private Subnet
-   Route tables
-   Security rules (depending on implementation)

This architecture separates **management access** from **database
workloads**, which is a recommended security pattern.

------------------------------------------------------------------------

# Repository Structure

Example structure:

    .
    ├── main.tf
    ├── variables.tf
    ├── outputs.tf
    ├── provider.tf
    ├── terraform.tfvars.example
    ├── schema.yaml
    └── README.md

  File                         Description
  ---------------------------- -----------------------------------
  `main.tf`                    Main infrastructure definition
  `variables.tf`               Input variables
  `outputs.tf`                 Outputs returned after deployment
  `provider.tf`                OCI provider configuration
  `terraform.tfvars.example`   Example variable values
  `schema.yaml`                OCI Resource Manager UI schema

------------------------------------------------------------------------

# Input Variables

The following variables must be provided:

  Variable                Description
  ----------------------- ---------------------------------------------
  `region`                OCI region where resources will be deployed
  `compartment_id`        OCID of the compartment
  `vcn_cidr_block_16`     CIDR block for the VCN
  `subnet_mgmt_cidr_24`   CIDR block for the management subnet
  `subnet_dbs_cidr_24`    CIDR block for the database subnet

Example:

``` hcl
region               = "sa-saopaulo-1"
compartment_id       = "ocid1.compartment.oc1..."
vcn_cidr_block_16    = "10.0.0.0/16"
subnet_mgmt_cidr_24  = "10.0.1.0/24"
subnet_dbs_cidr_24   = "10.0.2.0/24"
```

------------------------------------------------------------------------

# Deployment Options

## Option 1 --- OCI Resource Manager

1.  Download or clone this repository.
2.  Upload it as a **Terraform stack** in OCI Resource Manager.
3.  Configure the variables.
4.  Run **Plan**.
5.  Run **Apply**.

------------------------------------------------------------------------

## Option 2 --- Terraform CLI

Clone the repository:

``` bash
git clone https://github.com/jefersonferr/vcn-dbs-tf.git
cd vcn-dbs-tf
```

Initialize Terraform:

``` bash
terraform init
```

Review the plan:

``` bash
terraform plan
```

Deploy infrastructure:

``` bash
terraform apply
```

------------------------------------------------------------------------

# Requirements

-   Terraform **\>= 1.3**
-   OCI Terraform Provider
-   OCI credentials configured

Example authentication methods:

-   OCI CLI configuration
-   Instance Principals
-   Resource Manager dynamic authentication

------------------------------------------------------------------------

# Security Best Practices

This architecture follows basic cloud security principles:

-   Separation between **public management access** and **private
    database networks**
-   Database subnet deployed as **private**
-   Recommended to use:
    -   **Bastion service**
    -   **Network Security Groups (NSGs)**
    -   **Private endpoints**

------------------------------------------------------------------------

# Use Cases

This Terraform stack can be used for:

-   Database landing zones
-   OCI workshops
-   Dev/Test environments
-   OCI networking labs
-   Cloud architecture demonstrations

------------------------------------------------------------------------

# Contributing

Contributions are welcome.

Possible improvements:

-   NSG support
-   NAT Gateway integration
-   Service Gateway
-   Database service modules

------------------------------------------------------------------------

# Author

**Jeferson Ferreira**

Cloud Architect \| Terraform \| Oracle Cloud Infrastructure

GitHub:\
https://github.com/jefersonferr
