locals {
  environment_vars = read_terragrunt_config(find_in_parent_folders("env.hcl"))
  region_vars      = read_terragrunt_config(find_in_parent_folders("region.hcl"))
  # Extract the variables we need for easy access
  env    = local.environment_vars.locals.environment
}

terraform {
  source = "../../../../../_envcommon/modules/route_53/zone"
}


include "root" {
  path = find_in_parent_folders()
  expose = true
}

inputs = {
  zone_name = "${local.env}.${include.root.inputs.parent_r53_zone_name}"
  parent_zone_id = include.root.inputs.parent_r53_zone_id
}
