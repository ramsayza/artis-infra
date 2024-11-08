locals {
  environment_vars = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  # Extract the variables we need for easy access
  env    = local.environment_vars.locals.environment
}

terraform {
  source = "git::https://github.com/terraform-aws-modules/terraform-aws-acm.git?ref=v5.1.1"
}


include "root" {
  path = find_in_parent_folders()
  expose = true
}

inputs = {
  validation_method = "DNS"
  subject_alternative_names = [
    "*.${local.env}.${include.root.inputs.parent_r53_zone_name}"
  ]
  wait_for_validation = true
}
