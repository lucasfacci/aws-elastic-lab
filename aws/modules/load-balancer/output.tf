output "aws_lb_target_group_arn" {
  value       = aws_lb_target_group.tg.arn
  description = "ARN of the load balancer target group."
}

output "alb_sg_id" {
  value       = aws_security_group.alb_sg.id
  description = "ID of the ALB security group."
}