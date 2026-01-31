variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "subnet_cidr" {
  description = "CIDR block for subnet"
  type        = string
}

variable "ec2_availability_zone" {
  description = "Availability zone for EC2"
  type        = string
}

variable "ssh_access_cidr" {
  description = "CIDR block for SSH access"
  type        = string
}

variable "subnet_cidr_2" {
  description = "CIDR block for second subnet"
  type        = string
}

variable "ec2_availability_zone_2" {
  description = "Availability zone for second subnet"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default     = {}
}
