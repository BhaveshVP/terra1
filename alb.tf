# ALB
resource "aws_lb" "alb" {
  name               = "Terra-arch-alb"
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]

  subnets = [
    aws_subnet.public.id,
    aws_subnet.public_2.id
  ]
}

# Target Group
resource "aws_lb_target_group" "tgrp" {
  name     = "tgrp-1"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.myvpc.id
}

# Listener
resource "aws_lb_listener" "listener" {
  load_balancer_arn = aws_lb.alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.tgrp.arn
  }
}

# Attach to target group
resource "aws_lb_target_group_attachment" "web_attach" {
  count = 3

  target_group_arn = aws_lb_target_group.tgrp.arn
  target_id        = aws_instance.web[count.index].id
  port             = 80
}