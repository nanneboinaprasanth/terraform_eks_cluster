# EKS Infrastructure as Code

A production-ready Terraform configuration for deploying Amazon EKS (Elastic Kubernetes Service) infrastructure on AWS with VPC networking, EC2 bastion host, S3 storage, and multi-AZ high availability.

## 📋 Architecture Overview

This project provisions:

- **VPC with Multi-AZ Networking**: VPC with public subnets in 2 availability zones
- **Internet Gateway & Route Tables**: Public internet access for resources
- **EC2 Bastion Host**: For cluster management and kubectl access
- **Amazon EKS Cluster**: Managed Kubernetes control plane (v1.29)
- **Auto-Scaling Worker Nodes**: EC2 instances automatically managed by EKS
- **S3 Bucket**: Private storage with versioning and public access blocking
- **Security Groups**: Network access control with principle of least privilege

### Architecture Diagram

```
Internet
    |
    v
[AWS Region: eu-north-1]
    |
    +---> [VPC: 10.0.0.0/16]
         |
         +---> [IGW] (Internet Gateway)
         |
         +---> [Route Table] 0.0.0.0/0 -> IGW
         |
         +---> [Subnet 1a: 10.0.1.0/24]
         |     |
         |     +---> [EC2 Bastion] (c7i-flex.large)
         |     |
         |     +---> [EKS Control Plane] (HA across AZs)
         |
         +---> [Subnet 1b: 10.0.2.0/24]
               |
               +---> [EKS Worker Nodes] (ASG: 1-3 nodes, t3.medium)
                     |
                     +---> [Pods running on Kubernetes]
[S3 Bucket: private, versioned]
```

## 🚀 Prerequisites

1. **AWS Account** with appropriate permissions (EKS, VPC, IAM, EC2, S3)
2. **AWS CLI** configured with credentials
3. **Terraform** >= 1.0 installed
4. **kubectl** for Kubernetes cluster management (optional but recommended)
5. **AWS Profile** named `myaws` in `~/.aws/credentials` (or edit in `terraform.tfvars`)

### Verify Prerequisites

```bash
# Check AWS CLI
aws --version

# Check Terraform
terraform version

# Check kubectl (optional)
kubectl version --client

# Verify AWS credentials
aws sts get-caller-identity --profile myaws
```

## 📦 Project Structure

```
.
├── main.tf                 # Root module - orchestrates all resources
├── variables.tf            # Input variables with descriptions
├── outputs.tf              # Output values for external use
├── provider.tf             # AWS provider configuration
├── data.tf                 # Data sources (current account, available zones, etc)
├── locals.tf               # Local values (common tags, naming)
├── terraform.tfvars        # Variable overrides (EDIT THIS FOR YOUR ENVIRONMENT)
├── .gitignore              # Git ignore patterns (state files, credentials, etc)
├── .github/
│   └── copilot-instructions.md  # AI agent instructions
├── modules/
│   ├── vpc/                # VPC, subnets, IGW, route tables
│   │   ├── main.tf
│   │   ├── subnet.tf       # Subnets and security groups
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── ec2/                # EC2 bastion host
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── eks/                # EKS cluster and node groups
│   │   ├── main.tf         # Cluster, IAM roles, security groups, node group
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── s3/                 # S3 bucket with security configurations
│       ├── main.tf         # Versioning, public access blocking
│       ├── variables.tf
│       └── outputs.tf
└── README.md               # This file
```

## 🔧 Configuration

### 1. Clone and Initialize

```bash
cd d:\terrraformcreateseks
terraform init
```

### 2. Edit `terraform.tfvars`

Update environment-specific values:

```hcl
aws_region  = "eu-north-1"           # Change if needed
aws_profile = "myaws"                # Change to your AWS profile name
vpc_cidr    = "10.0.0.0/16"         # Can be customized if conflicts exist
s3_bucket_name = "my-unique-bucket"  # Must be globally unique
ssh_access_cidr = "YOUR.IP.HERE/32"  # Restrict SSH for security
```

**⚠️ Security Tips:**
- Never commit `terraform.tfvars` if it contains secrets
- For production: use `terraform.tfvars.example` and keep actual values in CI/CD secrets
- Restrict SSH access: use your corporate IP or VPN range instead of `0.0.0.0/0`

### 3. Review and Plan

```bash
terraform plan -out=tfplan
```

This shows exactly what will be created. Review carefully before applying.

### 4. Apply Configuration

```bash
terraform apply tfplan
```

The first deployment takes ~10-15 minutes (mostly waiting for EKS cluster creation).

## 📊 Useful Commands

### View Cluster Information

```bash
# Get cluster details
terraform output eks_cluster_endpoint
terraform output eks_cluster_id
terraform output ec2_public_ip

# Configure kubectl
aws eks update-kubeconfig \
  --name terraform-eks-cluster \
  --region eu-north-1 \
  --profile myaws

# Verify cluster access
kubectl get nodes
kubectl get pods --all-namespaces
```

### Modify Cluster Size

Edit `terraform.tfvars` to scale:

```hcl
eks_desired_size = 3     # Scale to 3 nodes
eks_max_size     = 5     # Allow up to 5 nodes
```

Apply the changes:

```bash
terraform plan -out=tfplan
terraform apply tfplan
```

Auto Scaling handles adding/removing nodes automatically.

### Destroy Infrastructure

```bash
terraform destroy
```

⚠️ **Warning:** This deletes ALL resources including the EKS cluster, VPC, and S3 bucket. Ensure data is backed up.

## 🔒 Security Best Practices

1. **SSH Access Control**: Restrict `ssh_access_cidr` to your IP or VPN range
2. **S3 Public Access**: Blocked by default via bucket policy
3. **EKS Endpoint**: Both public and private access enabled; consider restricting for production
4. **IAM Least Privilege**: Worker nodes have read-only ECR access; add custom policies as needed
5. **State File Management**: Store `terraform.tfstate` in secure remote backend (S3 + DynamoDB)

## 📋 Customization Examples

### Change Kubernetes Version

In `terraform.tfvars`:

```hcl
eks_cluster_version = "1.30"  # Default is 1.29
```

### Change Instance Types

For production workloads, upgrade node instances:

```hcl
eks_instance_type = "t3.large"  # More memory/CPU
ec2_instance_type = "t3.medium" # For bastion
```

### Add More Worker Nodes

```hcl
eks_desired_size = 5  # Scale to 5 nodes
eks_max_size     = 10 # Allow up to 10 nodes
```

## 🐛 Troubleshooting

### EKS Cluster Stuck Creating

```bash
# Check Terraform logs
terraform show

# Check AWS CloudFormation (EKS uses CF under the hood)
aws cloudformation describe-stacks --region eu-north-1
```

### Can't SSH into EC2

```bash
# Verify security group allows SSH
aws ec2 describe-security-groups --region eu-north-1

# Check SSH key pair exists (create if needed)
aws ec2 describe-key-pairs --region eu-north-1
```

### kubectl: unable to connect to cluster

```bash
# Re-configure kubeconfig
aws eks update-kubeconfig \
  --name terraform-eks-cluster \
  --region eu-north-1

# Verify token validity
aws sts get-caller-identity
```

## 📚 Learning Resources

- [AWS EKS Documentation](https://docs.aws.amazon.com/eks/)
- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest/docs)
- [Kubernetes Official Docs](https://kubernetes.io/docs/)
- [AWS Well-Architected Framework](https://aws.amazon.com/architecture/well-architected/)

## 🤝 Contributing

To improve this configuration:

1. Test changes in a non-production environment
2. Document any new variables or resources
3. Update this README with new features
4. Validate with `terraform validate` and `terraform fmt`

## 📝 License

This Terraform configuration is provided as-is for educational and operational purposes.

## ⚠️ Important Disclaimers

- **Costs**: EKS cluster costs ~$0.10/hour + worker node costs. Review AWS pricing before deploying.
- **Security**: This setup allows public SSH access (0.0.0.0/0 by default). Restrict to your IP in production.
- **Backup**: S3 bucket is included but no automatic backups of EKS data. Implement backup policies separately.
- **Compliance**: Review security and compliance requirements for your organization before using.

---

**Last Updated**: January 30, 2026  
**Terraform Version**: >= 1.0  
**AWS Provider**: >= 6.0
