terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.75.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
  }
}
 
provider "aws" {
  region = "ap-south-1"
}
 
 

 
 
data "aws_vpc" "default" {
  default = true
}
resource "tls_private_key" "windows" {
  algorithm = "RSA"
  rsa_bits  = 2048
}
 
resource "aws_key_pair" "windows" {
  key_name   = "windows-new-key"
  public_key = tls_private_key.windows.public_key_openssh
}
 
resource "local_sensitive_file" "windows_private_key" {
  content         = tls_private_key.windows.private_key_pem
  filename        = "${path.module}/windows-new-key.pem"
  file_permission = "0600"
}
 
resource "aws_security_group" "windows_rdp" {
  name        = "windows-rdp"
  description = "Allow RDP from my IP"
  vpc_id      = data.aws_vpc.default.id
 
  ingress {
    description = "RDP"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
 
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_iam_role" "role" {
  name = "ridhima-EC2-Role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Action    = "sts:AssumeRole"
      Effect    = "Allow"
      Principal = { Service = join(".", ["ec2", "amazonaws", "com"]) }
    }]
  })
}
resource "aws_iam_instance_profile" "instance_profile" {
  name = "ridhima-EC2-Instance-Profile"
  role = aws_iam_role.role.name
}
resource "aws_instance" "Ridhima-devops-bucket" {
  ami                         = "ami-0d40c2c68ab4b277c"
  instance_type               = "t3.micro"
  key_name                    = aws_key_pair.windows.key_name
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.windows_rdp.id]
  iam_instance_profile         = aws_iam_instance_profile.instance_profile.name
 
 
  tags = {
    Name = "Ridhima-devops-bucket"
  }
}