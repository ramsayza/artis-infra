variable "cluster_id" {
  description = "The ID of the EKS cluster"
  type        = string
}

variable "external_dns_zone_id" {
  description = "the DNS zone ID that external dns points to"
  type        = string
  default     = ""
}
variable "external_dns_settings" {
  type        = map(any)
  default     = {}
  description = "Additional settings which will be passed to the Helm chart values, see https://hub.helm.sh/charts/bitnami/external-dns"
}