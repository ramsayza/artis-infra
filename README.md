# Artist Works Software Company - Terragrunt Infrastructure Repository

Welcome to the Terragrunt Infrastructure Repository for Artist Works Software Company. This repository contains configurations and modules to manage our infrastructure as code (IaC) using [Terragrunt](https://terragrunt.gruntwork.io/). Terragrunt simplifies and enhances the management of our Terraform configurations by providing additional capabilities like dependency management, remote state management, and DRY principles.

## Prerequisites

To work with this repository, you will need the following installed locally:

- [Terraform](https://www.terraform.io/downloads.html) (vX.X.X)
- [Terragrunt](https://terragrunt.gruntwork.io/) (vX.X.X)
- [AWS CLI](https://aws.amazon.com/cli/) (or another cloud provider's CLI as required)

> **Note:** Ensure your credentials and access permissions to the relevant cloud accounts are correctly configured.

## Repository Structure

The repository is organized by AWS accounts thne by region

Please put all common terrafrom code in _envcommon