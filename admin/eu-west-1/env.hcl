# Set common variables for the environment. This is automatically pulled in in the root terragrunt.hcl configuration to
# feed forward to the child modules.
locals {
  environment = "${basename(get_terragrunt_dir())}"
  default_ssh_key      = "ramsay-build"
  vpc_cidr = "172.20.0.0/16"
}
