locals {
  environment_vars = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  # Extract the variables we need for easy access
  region   = local.region_vars.locals.aws_region
  env      = local.environment_vars.locals.environment
  azs      = ["${local.region_vars.locals.aws_region}a", "${local.region_vars.locals.aws_region}b", "${local.region_vars.locals.aws_region}c"]

  tags = {
    env        = local.environment_vars.locals.environment
    GithubRepo = "terraform-aws-vpc"
    GithubOrg  = "terraform-aws-modules"
  }
}


# Terragrunt will copy the Terraform configurations specified by the source parameter, along with any files in the
# working directory, into a toutpuemporary folder, and execute your Terraform commands in that folder.
terraform {
  source = "git::git@github.com:terraform-aws-modules/terraform-aws-vpc?ref=v5.13.0"
}

# Include all settings from the root terragrunt.hcl file
include "root" {
  path = find_in_parent_folders()
  expose = true
}

# These are the variables we have to pass in to use the module specified in the terragrunt configuration above
inputs = {
  name                         = "${local.env}"
  cidr                         = include.root.inputs.vpc_cidr
  azs                          = local.azs
  private_subnets              = [for k, v in local.azs : cidrsubnet(include.root.inputs.vpc_cidr, 8, k)]
  public_subnets               = [for k, v in local.azs : cidrsubnet(include.root.inputs.vpc_cidr, 8, k + 4)]
  database_subnets             = [for k, v in local.azs : cidrsubnet(include.root.inputs.vpc_cidr, 8, k + 8)]
  intra_subnets                = [for k, v in local.azs : cidrsubnet(include.root.inputs.vpc_cidr, 8, k + 20)]
  enable_dns_hostnames         = true
  enable_nat_gateway           = true
  single_nat_gateway           = true
  create_database_subnet_group = true

  tags = local.tags

  public_subnet_tags = {
    env = local.env
  }

  private_subnet_tags = {
    env = local.env
  }

  database_subnets_tags = {
    env = local.env
  }

  intra_subnets_tags = {
    env = local.env
  }

  enable_dhcp_options      = true
  dhcp_options_domain_name = "${local.region}.compute.internal"

}