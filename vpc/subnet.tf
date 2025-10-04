resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block1[0]
  availability_zone = var.availability_zone[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "public_subnet"
    Tier = "Public"
  }
}


resource "aws_subnet" "private_subnet" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block1[1]
  availability_zone = var.availability_zone[0]

  tags = {
    Name = "private_subnet"
    Tier = "Private"
  }
}

resource "aws_subnet" "public_subnet_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block1[2]
  availability_zone = var.availability_zone[1]
  map_public_ip_on_launch = true
  tags = {
    Name = "public_subnet_2"
    Tier = "Public"
  }
}

resource "aws_subnet" "private_subnet_2" {
  vpc_id            = aws_vpc.main.id
  cidr_block        = var.cidr_block1[3]
  availability_zone = var.availability_zone[1]
  tags = {
    Name = "private_subnet_2"
    Tier = "Private"
  }
}

