output "PublicSubnet1_id" {
  description = "ID de subred pública"
  value       = aws_subnet.PublicSubnet1.id
}

output "sg_frontend_id" {
  description = "ID grupo de seguridad"
  value       = aws_security_group.sg_frontend.id
}