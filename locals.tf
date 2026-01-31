# Common values and reusable configurations
locals {
  # Project metadata
  project_name = "eks-infrastructure"
  environment  = "production"
  
  # Common tags applied to all resources
  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    CreatedAt   = "2026-01-30"
  }
  
  # Naming convention prefix for all resources
  name_prefix = "${local.project_name}-${local.environment}"
}
