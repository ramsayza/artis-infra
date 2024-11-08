output "sg_id" {
  value       = aws_security_group.security_group.id
  description = "The ID of the created security group."
}
