variable "environment" {
  description = "Environment name (e.g., dev, staging, prod)"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where the ALB and EC2 instances will reside"
  type        = string
}

variable "alb_subnet_ids" {
  description = "List of public subnet IDs for the internet-facing ALB"
  type        = list(string)
}

variable "instance_subnet_ids" {
  description = "List of subnet IDs for the Auto Scaling Group instances"
  type        = list(string)
}

variable "instance_type" {
  description = "EC2 instance type for application servers"
  type        = string
  default     = "t3.micro"
}

variable "min_size" {
  description = "Minimum number of EC2 instances in the ASG"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of EC2 instances in the ASG"
  type        = number
  default     = 2
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances in the ASG"
  type        = number
  default     = 1
}

variable "acm_certificate_arn" {
  description = "Optional ACM certificate ARN to enable HTTPS (TLS 1.3) and HTTP->HTTPS redirect"
  type        = string
  default     = ""
}
