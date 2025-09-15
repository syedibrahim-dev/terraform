

output "db_private_ip" {
  description = "Private IP of the DB instance"
  value       = aws_instance.db.private_ip
}

output "db_sg_id" {
  description = "Security Group ID for DB"
  value       = aws_security_group.db_sg.id
}
