output "vpc_id" {
  value       = module.vpc.vpc_id
  description = "The ID of the VPC"
}
output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
  description = "The IDs of the public subnets"
}   
output "private_subnet_ids" {
  value       = module.vpc.private_subnet_ids
  description = "The IDs of the private subnets"
}
output "availability_zones" {
    value       = module.vpc.availability_zones
    description = "The availability zones of the subnets"
}

output "instance_id" {
  value       = aws_instance.web.id
  description = "The ID of the EC2 instance"
}
output "instance_public_ip" {
  value       = aws_instance.web.public_ip
  description = "The public IP address of the EC2 instance"
}   
