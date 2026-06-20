variable "prefix" {
  type        = string
  description = "Name prefix from the naming module."
}

variable "location" {
  type        = string
  description = "Azure region for this environment."
}

variable "vnet_cidr" {
  type        = string
  description = "Address space for the virtual network."
}

variable "tags" {
  type        = map(string)
  description = "Tags to apply to every resource."
}
