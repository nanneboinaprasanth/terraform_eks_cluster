# EC2 bastion host for cluster management
# Provides SSH access for kubectl and other management operations
resource "aws_instance" "ec2" {
  ami                    = var.ec2_ami
  instance_type          = var.ec2_instance_type
  availability_zone      = var.ec2_availability_zone
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]

  tags = merge(
    var.tags,
    {
      Name = "eks-bastion-host"
    }
  )
}
