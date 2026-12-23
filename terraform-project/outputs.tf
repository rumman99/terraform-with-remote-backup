output "instance_public_ip" {
  value = values(aws_instance.ec2_tf)[*].public_ip
}

output "instance_public_dns" {
  value = values(aws_instance.ec2_tf)[*].public_dns
}

output "instance_private_ip" {
  value = values(aws_instance.ec2_tf)[*].private_ip
}
