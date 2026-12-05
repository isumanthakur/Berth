variable "name_prefix" {
  description = "Prefix used in resource names, e.g. berth-dev."
  type        = string
}

variable "location" {
  description = "Azure region."
  type        = string
}

variable "resource_group_name" {
  description = "Resource group the network is created in."
  type        = string
}

variable "address_space" {
  description = "CIDR ranges for the VNet."
  type        = list(string)
}

variable "subnets" {
  description = "Subnets to create, keyed by short name (becomes snet-<key>)."
  type = map(object({
    address_prefixes                  = list(string)
    private_endpoint_network_policies = optional(string, "Disabled")
  }))
}

variable "tags" {
  description = "Tags applied to every resource."
  type        = map(string)
  default     = {}
}
