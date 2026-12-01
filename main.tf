terraform {
  backend "s3" {
    bucket         = "my-terraform-state-bucket-krishna"
    key            = "ec2/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-locks"
  }
}

provider "aws" {
  region = var.aws_region
}

resource "aws_instance" "my_ec2" {
  ami           = var.ami_id
  instance_type = var.instance_type
  private_ip    = "172.31.16.200" # Must fall within your default VPC subnet CIDR (e.g., 172.31.16.0/20)

  tags = {
    Name = "Simple-EC2"
  }
}

resource "aws_eip" "my_eip" {
  domain = "vpc"

  tags = {
    Name = "Simple-EC2-EIP"
  }
}

resource "aws_eip_association" "eip_assoc" {
  instance_id        = aws_instance.my_ec2.id
  allocation_id      = aws_eip.my_eip.id
  private_ip_address = aws_instance.my_ec2.private_ip
}
