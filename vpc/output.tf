output "vpc_id" {
  value       = aws_vpc.main.id
  description = "The ID of the VPC"
}


output "public_subnet_ids" {
  value       = [aws_subnet.public_subnet.id, aws_subnet.public_subnet_2.id]
  description = "The IDs of the public subnets"
}

output "private_subnet_ids" {
  value       = [aws_subnet.private_subnet.id, aws_subnet.private_subnet_2.id]
  description = "The IDs of the private subnets"
}

output "availability_zones" {
  value       = [aws_subnet.public_subnet.availability_zone, aws_subnet.public_subnet_2.availability_zone]
  description = "The availability zones of the subnets"
}

