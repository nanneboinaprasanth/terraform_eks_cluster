# Data sources for retrieving AWS information

# Get current AWS account ID
data "aws_caller_identity" "current" {}

# Get available AWS regions
data "aws_region" "current" {
  region = var.aws_region
}

# Get the most recent Ubuntu 22.04 LTS AMI if needed for dynamic AMI selection
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Get all availability zones in the current region
data "aws_availability_zones" "available" {
  state = "available"
}

# Get current machine's public IP address
data "http" "my_ip" {
  url = "https://checkip.amazonaws.com"
}

# Local values for convenient reference
locals {
  my_ip_cidr = "${chomp(data.http.my_ip.response_body)}/32"
}
