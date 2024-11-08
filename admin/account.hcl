# Set account-wide variables. These are automatically pulled in to configure the remote state bucket in the root
# terragrunt.hcl configuration.
locals {
  account_name   = "admin"
  aws_account_id    = "admin_AWS_ACCOUNT_ID"
  aws_profile       = "artis-account"
  #deploy_policy_arn = "arn:aws:iam::AWS_ACCOUNT_ID:role/artis-enginfra-role"
}
