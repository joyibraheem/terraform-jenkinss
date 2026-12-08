output "private_ips" {
  description = "Map of instance name => private IP"
  value       = { for name, inst in aws_instance.this : name => inst.private_ip }
}

output "instance_ids" {
  value = { for name, inst in aws_instance.this : name => inst.id }
}