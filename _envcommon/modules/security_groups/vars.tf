variable "cidr_rules" {
  type        = any
  default     = []
  description = "List of CIDR rules for security group ingress/egress."
}

variable "description" {
  type        = string
  default     = ""
  description = "Description for the security group."
}

variable "self_access" {
  type        = bool
  default     = true
  description = "Whether to allow self-referencing security group rules."
}

variable "sg_name" {
  type        = string
  description = "The name of the security group."
}

variable "sg_rules" {
  type        = any
  default     = []
  description = "List of security group rules."
}

variable "vpc_id" {
  type        = string
  description = "The VPC ID where the security group will be created."
}
