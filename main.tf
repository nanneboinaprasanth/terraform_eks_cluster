# VPC and networking foundation - creates VPC, subnets, IGW, and route tables
# with multi-AZ setup for high availability
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr                = var.vpc_cidr
  subnet_cidr             = var.subnet_cidr
  ec2_availability_zone   = var.ec2_availability_zone
  ssh_access_cidr         = var.ssh_access_cidr
  subnet_cidr_2           = var.subnet_cidr_2
  ec2_availability_zone_2 = var.ec2_availability_zone_2
  
  tags = local.common_tags
}

# EC2 bastion host for cluster management and testing
# Note: For production, consider using AWS Systems Manager Session Manager instead
module "ec2" {
  source = "./modules/ec2"

  ec2_ami                = var.ec2_ami
  ec2_instance_type      = var.ec2_instance_type
  ec2_availability_zone  = var.ec2_availability_zone
  subnet_id              = module.vpc.subnet_id
  security_group_id      = module.vpc.security_group_id
  
  tags = local.common_tags
}

# S3 bucket for application data storage
# Configured with versioning and public access blocking for security
module "s3" {
  source = "./modules/s3"

  s3_bucket_name = var.s3_bucket_name
  
  tags = local.common_tags
}

# Amazon EKS Kubernetes cluster with managed node group
# Provides serverless Kubernetes control plane with auto-scaling worker nodes
module "eks" {
  source = "./modules/eks"

  cluster_name    = var.eks_cluster_name
  cluster_version = var.eks_cluster_version
  subnet_ids      = [module.vpc.subnet_id, module.vpc.subnet_id_2]
  vpc_id          = module.vpc.vpc_id
  desired_size    = var.eks_desired_size
  min_size        = var.eks_min_size
  max_size        = var.eks_max_size
  instance_type   = var.eks_instance_type
  
  tags = local.common_tags
}


