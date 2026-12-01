variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "vpc_cidr" {
  description = "Base CIDR block for the VPC"
  type        = string
}

variable "availability_zones" {
  description = "List of two Availability Zones for multi-AZ resilience"
  type        = list(string)
}
