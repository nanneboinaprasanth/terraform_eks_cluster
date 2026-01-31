variable "vpc_cidr" {
  description = "CIDR block for VPC. Must not overlap with other networks. Default: 10.0.0.0/16 covers 65,536 addresses"
  type        = string
  default     = "10.0.0.0/16"
}

variable "subnet_cidr" {
  description = "CIDR block for primary subnet in eu-north-1a. Must be subset of vpc_cidr. Default: 10.0.1.0/24 covers 256 addresses"
  type        = string
  default     = "10.0.1.0/24"
}

variable "subnet_cidr_2" {
  description = "CIDR block for secondary subnet in eu-north-1b for high availability. Default: 10.0.2.0/24"
  type        = string
  default     = "10.0.2.0/24"
}

variable "aws_region" {
  description = "AWS region for all resources. Options: us-east-1, eu-west-1, eu-north-1, etc. Note: Some services may not be available in all regions"
  type        = string
  default     = "eu-north-1"
}

variable "aws_profile" {
  description = "AWS credential profile name from ~/.aws/credentials. Ensure this profile has appropriate IAM permissions for EKS creation"
  type        = string
  default     = "myaws"
}

variable "ec2_ami" {
  description = "AMI ID for EC2 bastion host. Default is Ubuntu 22.04 LTS in eu-north-1. Run 'aws ec2 describe-images' to find AMIs for other regions"
  type        = string
  default     = "ami-073130f74f5ffb161"
}

variable "ec2_instance_type" {
  description = "EC2 instance type for bastion host. Default: c7i-flex.large is suitable for general workloads. Use t3.medium for cost-optimization"
  type        = string
  default     = "c7i-flex.large"
}

variable "ec2_availability_zone" {
  description = "Availability zone for primary EC2 instance. Must match vpc region. Default: eu-north-1a"
  type        = string
  default     = "eu-north-1a"
}

variable "ec2_availability_zone_2" {
  description = "Availability zone for secondary resources (multi-AZ). Default: eu-north-1b"
  type        = string
  default     = "eu-north-1b"
}

variable "s3_bucket_name" {
  description = "S3 bucket name for application storage. Must be globally unique across AWS. No underscores or uppercase letters allowed. Change from 'adminprasanth' to your desired name"
  type        = string
  default     = "adminprasanth"

  validation {
    condition     = can(regex("^[a-z0-9][a-z0-9-]{1,61}[a-z0-9]$", var.s3_bucket_name))
    error_message = "S3 bucket name must be lowercase, start/end with alphanumeric, and contain only hyphens as special char."
  }
}

variable "ssh_access_cidr" {
  description = "CIDR block allowed for SSH access to EC2 bastion. Use 0.0.0.0/0 for testing only. For production, restrict to your IP or corporate network (e.g., 203.0.113.0/24)"
  type        = string
  default     = "0.0.0.0/0"
}

variable "eks_cluster_name" {
  description = "Name of the EKS Kubernetes cluster. Used for kubectl context and AWS resource tagging"
  type        = string
  default     = "terraform-eks-cluster"
}

variable "eks_cluster_version" {
  description = "Kubernetes version for EKS cluster. Options: 1.27, 1.28, 1.29, 1.30. Check AWS EKS documentation for recommended versions"
  type        = string
  default     = "1.29"
}

variable "eks_desired_size" {
  description = "Desired number of worker nodes in EKS cluster. Auto Scaling Group will maintain this target. Example: 2 = 2 nodes"
  type        = number
  default     = 2
}

variable "eks_min_size" {
  description = "Minimum number of worker nodes. Auto Scaling will never scale below this. Example: 1 ensures cluster never loses all nodes"
  type        = number
  default     = 1
}

variable "eks_max_size" {
  description = "Maximum number of worker nodes. Auto Scaling will never scale above this for cost control. Example: 3 limits budget"
  type        = number
  default     = 3
}

variable "eks_instance_type" {
  description = "EC2 instance type for EKS worker nodes. c7i-flex.large is good for general workloads. Use t3.small or t3.micro for cost optimization. t3.large or better for production workloads"
  type        = string
  default     = "c7i-flex.large"
}


