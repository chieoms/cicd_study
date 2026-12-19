# Internal ALB
resource "aws_lb" "private_alb" {
  name               = var.private_alb_name
  internal           = true
  load_balancer_type = "application"
  security_groups    = var.security_group_ids
  subnets            = var.subnet_ids

  enable_deletion_protection = var.enable_deletion_protection
  idle_timeout               = var.idle_timeout
  enable_http2               = var.enable_http2

  tags = merge(var.tags, { Name = var.private_alb_name })
}

# Target group
resource "aws_lb_target_group" "private_tg" {
  name        = "${var.private_alb_name}-tg"
  port        = var.target_port
  protocol    = var.target_protocol
  vpc_id      = var.vpc_id
  target_type = var.target_type

  health_check {
    enabled             = true
    path                = var.health_check_path
    port                = var.health_check_port
    protocol            = var.target_protocol
    healthy_threshold   = var.healthy_threshold
    unhealthy_threshold = var.unhealthy_threshold
    timeout             = var.health_check_timeout
    interval            = var.health_check_interval
    matcher             = var.health_check_matcher
  }

  tags = merge(var.tags, { Name = "${var.private_alb_name}-tg" })
}

# Listener (HTTP)
resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.private_alb.arn
  port              = var.listener_port
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.private_tg.arn
  }

  tags = var.tags
}

# Attach EC2 instances to the target group
# resource "aws_lb_target_group_attachment" "this" {
#   for_each = toset(var.target_instance_ids)

#   target_group_arn = aws_lb_target_group.private_tg.arn
#   target_id        = each.value
#   port             = var.target_port
# }

resource "aws_lb_target_group_attachment" "this" {
  for_each = {
    for idx, instance_id in var.target_instance_ids :
    idx => instance_id
  }

  target_group_arn = aws_lb_target_group.private_tg.arn
  target_id        = each.value
  port             = var.target_port
}

