data "http" "my_ip" {
  url = "https://ipv4.icanhazip.com/"
}

locals {
  my_ip_cidr = "${trimspace(data.http.my_ip.response_body)}/32"
}

resource "aws_security_group" "ec2_sg" {
  name        = "ec2-lab-sg"
  description = "EC2 security group"
  vpc_id      = var.vpc_id

  # Allow HTTP only for the ALB security group
  ingress {
    description     = "HTTP from ALB"
    from_port       = 80
    to_port         = 80
    protocol        = "tcp"
    security_groups = [var.alb_sg_id] # ALB SG
  }

  # (Optional) SSH only from my IP
  ingress {
    description = "SSH from my IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [local.my_ip_cidr]
  }

  # Egress allowed to any destiny
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "ec2-lab-sg"
  }
}
