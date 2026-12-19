output "server_sg_id" {
  value = aws_security_group.server_sg.id
}


output "private_alb_sg_id" {
  value = aws_security_group.private_alb_sg.id
}