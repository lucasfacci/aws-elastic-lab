variable "key_pair_name" {
  type        = string
  description = "Name of the key pair."
}

variable "vpc_id" {
  type        = string
  description = "ID of the AWS VPC."
}

variable "public_subnet_a_id" {
  type        = string
  description = "ID of the public subnet a."
}

variable "public_subnet_b_id" {
  type        = string
  description = "ID of the public subnet b."
}

variable "aws_lb_target_group_arn" {
  type        = string
  description = "ARN of the load balancer target group."
}

variable "alb_sg_id" {
  type        = string
  description = "ID of the ALB seurity group."
}