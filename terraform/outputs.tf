output "web_ids" {
  description = "Instance IDs"
  value       = aws_instance.web[*].id
}

output "web_public_ips" {
  description = "Public IPs for the lab (production would use private IPs and SSM)"
  value       = aws_instance.web[*].public_ip
}
