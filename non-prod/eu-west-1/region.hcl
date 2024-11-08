# Set common variables for the region. This is automatically pulled in in the root terragrunt.hcl configuration to
# configure the remote state bucket and pass forward to the child modules as inputs.
locals {
  account_vars = read_terragrunt_config(find_in_parent_folders("account.hcl"))
  aws_region   = "${basename(get_terragrunt_dir())}"
  account_name  = "${local.account_vars.locals.account_name}"
  }
