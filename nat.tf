# Elastic IP
resource "aws_eip" "nat_eip" {
  count  = var.enable_nat ? 1 : 0
  domain = "vpc"

  tags = {
    Name = "Terra-nat-eip"
  }
}

# NAT Gateway
resource "aws_nat_gateway" "nat" {
  count         = var.enable_nat ? 1 : 0
  allocation_id = aws_eip.nat_eip[0].id
  subnet_id     = aws_subnet.public.id

  tags = {
    Name = "Terra-nat"
  }

  depends_on = [aws_internet_gateway.myvpc]
}

# Route from private subnet to NAT
resource "aws_route" "private_nat_route" {
  count                  = var.enable_nat ? 1 : 0
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.nat[0].id
}
