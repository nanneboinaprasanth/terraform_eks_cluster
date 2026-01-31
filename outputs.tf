# ====================
# VPC Outputs
# ====================

output "vpc_id" {
  description = "VPC ID - Use this for manual resource creation in the same network"
  value       = module.vpc.vpc_id
}

output "subnet_id" {
  description = "Primary Subnet ID (Availability Zone: eu-north-1a)"
  value       = module.vpc.subnet_id
}

output "subnet_id_2" {
  description = "Secondary Subnet ID (Availability Zone: eu-north-1b) - For high availability"
  value       = module.vpc.subnet_id_2
}

# ====================
# EC2 Outputs
# ====================

output "ec2_instance_id" {
  description = "EC2 instance ID - Useful for SSH access and management"
  value       = module.ec2.instance_id
}

output "ec2_public_ip" {
  description = "EC2 public IP address - Use this to SSH into the bastion host"
  value       = module.ec2.instance_public_ip
}

# ====================
# S3 Outputs
# ====================

output "s3_bucket_name" {
  description = "S3 bucket name - Reference for application data storage"
  value       = module.s3.bucket_id
}

# ====================
# EKS Cluster Outputs
# ====================

output "eks_cluster_id" {
  description = "EKS Cluster ID - Use for kubectl context configuration"
  value       = module.eks.cluster_id
}

output "eks_cluster_endpoint" {
  description = "EKS Cluster API endpoint - Required for kubectl connections"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_arn" {
  description = "EKS Cluster ARN - Required for IAM role associations"
  value       = module.eks.cluster_arn
}

output "eks_node_group_id" {
  description = "EKS Node Group ID - Tracks managed worker node configuration"
  value       = module.eks.node_group_id
}