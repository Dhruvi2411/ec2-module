output "ec2_public_ip" {
  description = "Elastic IP attached to EC2"
  value       = module.ec2.public_ip
}
