output "instance_id" {
  description = "EC2 iinstance ID"
  value = aws_instance.my_ec2.id
}

output "public_ip" {
  description = "Public IP address of the EC2 instance"
  value = aws_instance.my_ec2.public_ip
}

output "instance_private_ip" {
  description = "Private IP address of the EC2 instance"
  value       = aws_instance.my_ec2.private_ip
}
