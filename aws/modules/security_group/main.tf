# Security Group Configuration for EC2 Instance
# -------------------------------------------------------------------------------------
resource "aws_security_group" "server_sg" {
  name        = var.security_group_name
  description = "Security group for server"
  vpc_id = var.vpc_id

  tags = var.tags
}


resource "aws_vpc_security_group_ingress_rule" "http_access_ipv4" {
  security_group_id = aws_security_group.server_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}

resource "aws_vpc_security_group_egress_rule" "all_outbound_ipv4" {
  security_group_id = aws_security_group.server_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}



# Security Group Configuration for EC2 Instance
# -------------------------------------------------------------------------------------
resource "aws_security_group" "private_alb_sg" {
  name        = var.private_alb_security_group_name
  vpc_id = var.vpc_id

  tags = var.tags
}


resource "aws_vpc_security_group_ingress_rule" "http_ipv4" {
  security_group_id = aws_security_group.private_alb_sg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "tcp"
  from_port         = 80
  to_port           = 80
}