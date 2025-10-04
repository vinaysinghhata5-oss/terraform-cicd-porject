terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 4.0"
    }
  }
  backend "s3" {
    bucket = "my-terraform-state-bucket-dev-1"
    key    = "vpc/terraform.tfstate"
    region = "ap-south-1"
  }

}
provider "aws" {
  region = "ap-south-1"
}
provider "aws" {
  alias  = "us_east_1"
  region = "us-east-1"
}
