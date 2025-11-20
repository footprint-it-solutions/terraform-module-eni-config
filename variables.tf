variable "availability_zone" {
  description = "The availability zone for the ENI configuration"
  type        = string
}

variable "security_groups" {
  description = "List of security group IDs to associate with the ENI configuration"
  type        = list(string)
}

variable "subnet_id" {
  description = "The subnet ID to use for the ENI configuration"
  type        = string
}
