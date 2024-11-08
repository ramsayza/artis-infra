variable "zone_name"            {
    description = "The Zone to be created"
    type = string
}

variable "parent_zone_id"       {     
    description = "The parent Zone to attach to"
    type = string
    default = ""
}

variable "vpc_id"       {     
    description = "The vpc to attach to if a private zone"
    type = string
    default = ""
}