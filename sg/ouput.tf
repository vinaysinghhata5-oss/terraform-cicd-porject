output "sg_id" {
  value = aws_security_group.allow_http_ssh.id
}

output "sg_arn" {
  value = aws_security_group.allow_http_ssh.arn
}
