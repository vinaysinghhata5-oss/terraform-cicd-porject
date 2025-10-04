data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}


module "vpc" {
  source = "./vpc"

  cidr_block        = "10.0.0.0/16"
  availability_zone = ["ap-south-1a", "ap-south-1b"]
}

module "sg" {
  source = "./sg"

  vpc_id = module.vpc.vpc_id
}

resource "aws_instance" "web" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = "t2.micro"
  subnet_id     = module.vpc.public_subnet_ids[0]
  key_name      = "terraform-key"
  associate_public_ip_address = true

  tags = {
    Name = "WebServer"
  }
}