output "vpc_id" {
  value = aws_vpc.vpc.id
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
}

output "a_private_subnet_id" {
  value = aws_subnet.a_private_subnet.id
}

output "b_private_subnet_id" {
  value = aws_subnet.b_private_subnet.id
}
