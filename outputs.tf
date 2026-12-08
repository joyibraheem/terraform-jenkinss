output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "private_ips" {
  description = "Private IPs of all instances"
  value       = module.ec2.private_ips
}