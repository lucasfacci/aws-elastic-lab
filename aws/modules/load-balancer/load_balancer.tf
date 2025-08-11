resource "aws_lb" "alb" {
  name               = "terraform-alb"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.alb_sg.id]
  subnets            = [var.public_subnet_a_id, var.public_subnet_b_id]

  tags = {
    Name = "terraform-alb"
  }
}