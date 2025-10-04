resource "aws_nat_gateway" "main" {
  allocation_id = aws_eip.nat.id
  subnet_id     = aws_subnet.public_subnet.id

  tags = {
    Name = "main_nat_gw"
  }
  depends_on = [aws_internet_gateway.main]
}
resource "aws_eip" "nat" {
#  vpc = true
  tags = {
    Name = "main_nat_eip"
  }
}