variable "availability_zone" {
  type    = list(string)
  default = ["ap-south-1a", "ap-south-1b"]
}

variable "cidr_block1" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24", "10.0.4.0/24"]
}


variable region {
  type        = string
  default     = "ap-south-1"
  description = "The AWS region to deploy resources in"
}

variable cidr_block{
  type        = string
  default     = "10.0.0.0/16"
  description = "The CIDR block for the VPC"
}