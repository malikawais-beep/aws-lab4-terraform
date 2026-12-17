
# Recreate the NAT Gateway in the existing public-b subnet
resource "aws_nat_gateway" "lab2" {
  allocation_id = "eipalloc-0a95d8cf969124d99"
  subnet_id     = "subnet-04b787e021d8d72af"

  tags = {
    Name      = "nat-b"
    Project   = "AWS-Lab4"
    ManagedBy = "Terraform"
    owner     = "awais"
    env       = "lab"
  }
}

# Restore the default route for app-a and data-a
resource "aws_route" "private_a_nat" {
  route_table_id         = "rtb-0a55454d1c64e8fa9"
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.lab2.id
}

# Restore the default route for app-b and data-b
resource "aws_route" "private_b_nat" {
  route_table_id         = "rtb-0ce432ab798d90d98"
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.lab2.id
}
