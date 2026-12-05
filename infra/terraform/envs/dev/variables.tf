variable "environment" {
  description = "Environment name, used in resource names and tags."
  type        = string
  default     = "dev"
}

variable "location" {
  description = "Azure region for this environment."
  type        = string
  default     = "centralindia"
}
