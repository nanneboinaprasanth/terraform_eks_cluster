terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Consider enabling remote backend for team collaboration
  # Example: S3 backend with state locking via DynamoDB
  # backend "s3" {
  #   bucket         = "terraform-state-bucket"
  #   key            = "eks/terraform.tfstate"
  #   region         = "eu-north-1"
  #   encrypt        = true
  #   dynamodb_table = "terraform-locks"
  # }
}

# AWS provider configuration with region and profile from variables
# Ensure AWS credentials are configured via ~/.aws/credentials
provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  default_tags {
    tags = local.common_tags
  }
}
