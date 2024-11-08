variable "route53_name" {
  default = ""
  type    = string
}

variable "route53_record_type" {
  default = "CNAME"
  type    = string
}

variable "route53_records" {
  default = []
  type    = list(any)
}

variable "route53_ttl" {
  default = 30
  type    = number
}

variable "route53_zone_id" {
  default = ""
  type    = string
}