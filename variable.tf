variable "aws_region" {
  default = "ap-south-1"
}

variable "ami_id" {
  default = "ami-0dee22c13ea7a9a67" # Amazon Linux 2023 (ap-south-1)
}

variable "instance_type" {
  default = "t3.micro"
}