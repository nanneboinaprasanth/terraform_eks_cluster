resource "aws_subnet" "main" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr
  availability_zone       = var.ec2_availability_zone
  map_public_ip_on_launch = true

  tags = merge(
    var.tags,
    {
      Name = "eks-subnet-primary"
    }
  )
}

resource "aws_subnet" "secondary" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = var.subnet_cidr_2
  availability_zone       = var.ec2_availability_zone_2
  map_public_ip_on_launch = true

  tags = merge(
    var.tags,
    {
      Name = "eks-subnet-secondary"
    }
  )
}

# Security group for EC2 bastion host
# Allows: SSH (22), HTTP (80), HTTPS (443), Custom app port (8080)
# SSH is restricted to specified CIDR, other ports open to internet (0.0.0.0/0)
resource "aws_security_group" "ec2" {
  name        = "eks-ec2-security-group"
  description = "Security group for EC2 bastion host - allows SSH, HTTP, HTTPS, and custom app traffic"
  vpc_id      = aws_vpc.main.id

  dynamic "ingress" {
    for_each = [22, 80, 443, 8080]
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      protocol    = "tcp"
      cidr_blocks = ingress.value == 22 ? [var.ssh_access_cidr] : ["0.0.0.0/0"]
    }
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(
    var.tags,
    {
      Name = "eks-ec2-sg"
    }
  )
}
