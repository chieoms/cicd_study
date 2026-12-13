

# EC2 INSTANCE
# -------------------------------------------------------------------------------------
resource "aws_instance" "server" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = aws_key_pair.server_key.key_name
  availability_zone      = var.availability_zone
  vpc_security_group_ids = [aws_security_group.server_sg.id]
  #iam_instance_profile   = aws_iam_instance_profile.ec2_s3.name
  associate_public_ip_address = true


  root_block_device {
    volume_size = 15
    volume_type = "gp3"

    delete_on_termination = true

    tags = merge(var.tags, {
      Name = "${var.server_name}-volume"
    })
  }

  tags = merge(var.tags, {
    Name = var.server_name
  })
}



# KEY PAIR
# -------------------------------------------------------------------------------------
resource "aws_key_pair" "server_key" {
  key_name   = "server_key"
  public_key = file("${path.root}/.ssh_keys/server_key.pub")
}



# Security Group Configuration for EC2 Instance
# -------------------------------------------------------------------------------------
resource "aws_security_group" "server_sg" {
  name        = "server_sg"
  description = "Security group for server"

  tags = var.security_group_tags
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

