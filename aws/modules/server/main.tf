# EC2 INSTANCE
# -------------------------------------------------------------------------------------
resource "aws_instance" "server" {
  ami                    = var.ami
  instance_type          = var.instance_type
  key_name               = aws_key_pair.server_key.key_name
  availability_zone      = var.availability_zone
  vpc_security_group_ids = var.server_sg_id
  iam_instance_profile   = var.aws_iam_instance_profile_name
  associate_public_ip_address = true
  user_data = var.user_data

  root_block_device {
    volume_size = var.volume_size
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
  key_name   = var.key_name
  public_key = var.public_key_name
}
