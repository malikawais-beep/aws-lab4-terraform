
# Create an encrypted EFS filesystem
resource "aws_efs_file_system" "shared" {
  encrypted = true

  tags = {
    Name      = "bootcamp-lab4-efs"
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
    Backup    = "daily"
  }
}

# EFS mount target in Availability Zone A
resource "aws_efs_mount_target" "app_a" {
  file_system_id = aws_efs_file_system.shared.id
  subnet_id      = "subnet-041a3fa41c09056d8"

  security_groups = ["sg-0496e6a08ac8daabf"]
}

# EFS mount target in Availability Zone B
resource "aws_efs_mount_target" "app_b" {
  file_system_id = aws_efs_file_system.shared.id
  subnet_id      = "subnet-05f41aca66c27e851"

  security_groups = ["sg-0496e6a08ac8daabf"]
}

# Add tags to the existing EFS security group
resource "aws_ec2_tag" "efs_sg_name" {
  resource_id = "sg-0496e6a08ac8daabf"
  key         = "Name"
  value       = "efs-sg"
}

resource "aws_ec2_tag" "efs_sg_project" {
  resource_id = "sg-0496e6a08ac8daabf"
  key         = "Project"
  value       = "AWS-Lab4"
}

resource "aws_ec2_tag" "efs_sg_managed_by" {
  resource_id = "sg-0496e6a08ac8daabf"
  key         = "ManagedBy"
  value       = "Terraform"
}

resource "aws_ec2_tag" "efs_sg_owner" {
  resource_id = "sg-0496e6a08ac8daabf"
  key         = "owner"
  value       = "awais"
}

resource "aws_ec2_tag" "efs_sg_env" {
  resource_id = "sg-0496e6a08ac8daabf"
  key         = "env"
  value       = "lab"
}

# EC2 instance in app subnet A - Amazon Linux 2023
resource "aws_instance" "efs_app_a" {
  ami                    = "ami-069054ceeb53c5ed0"
  instance_type          = "t3.micro"
  subnet_id              = "subnet-041a3fa41c09056d8"
  vpc_security_group_ids = ["sg-01a4ab2284d8de2de"]
  iam_instance_profile   = "bootcamp-ssm-role"

  root_block_device {
    volume_type = "gp3"
    volume_size = 8

    tags = {
      Name      = "lab4-efs-app-a-root"
      Project   = "AWS-Lab4"
      ManagedBy = "Terraform"
      owner     = "awais"
      env       = "lab"
      Backup    = "daily"
    }
  }

  tags = {
    Name      = "lab4-efs-app-a"
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

# EC2 instance in app subnet B - Amazon Linux 2023
resource "aws_instance" "efs_app_b" {
  ami                    = "ami-069054ceeb53c5ed0"
  instance_type          = "t3.micro"
  subnet_id              = "subnet-05f41aca66c27e851"
  vpc_security_group_ids = ["sg-01a4ab2284d8de2de"]
  iam_instance_profile   = "bootcamp-ssm-role"

  root_block_device {
    volume_type = "gp3"
    volume_size = 8

    tags = {
      Name      = "lab4-efs-app-b-root"
      Project   = "AWS-Lab4"
      ManagedBy = "Terraform"
      owner     = "awais"
      env       = "lab"
    }
  }

  tags = {
    Name      = "lab4-efs-app-b"
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}
