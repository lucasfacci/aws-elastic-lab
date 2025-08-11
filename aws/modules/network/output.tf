output "vpc_id" {
  value       = aws_vpc.vpc.id
  description = "ID of the AWS VPC."
}

output "public_subnet_a_id" {
  value       = aws_subnet.public_subnet_a.id
  description = "ID of the public subnet a."
}

output "public_subnet_b_id" {
  value       = aws_subnet.public_subnet_b.id
  description = "ID of the public subnet b."
}