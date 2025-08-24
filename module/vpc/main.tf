# Create a VPC
resource "aws_vpc" "three_tier" {
  cidr_block = var.vpc_cidr
  tags = {
    Name = "three-tier-vpc"
  }
}

# Create an Public Subnet
resource "aws_subnet" "public_subnet" {
  vpc_id            = aws_vpc.three_tier.id
  cidr_block        = "10.0.0.0/20"
  availability_zone = "us-east-1a"
  tags = {
    Name = "public-subnet"
  }
}

# Create a Private Subnet server
resource "aws_subnet" "private_subnet_server" {
  vpc_id            = aws_vpc.three_tier.id
  cidr_block        = "10.0.16.0/20"
  availability_zone = "us-east-1b"
  tags = {
    Name = "private-subnet-server"
  }
}

# Create a Private Subnet database
resource "aws_subnet" "private_subnet_database" {
  vpc_id            = aws_vpc.three_tier.id
  cidr_block        = "10.0.32.0/20"
  availability_zone = "us-east-1c"
  tags = {
    Name = "private-subnet-database"
  }
}

# Create an Internet Gateway
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.three_tier.id
  tags = {
    Name = "three-tier-igw"
  }
}

# Create a Route Table for the Public Subnet
resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.three_tier.id
  tags = {
    Name = "public-route-table"
  }
}

# Attach the Internet Gateway to the Public Route Table
resource "aws_route" "public_route" {
  route_table_id         = aws_route_table.public_route_table.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.igw.id
}

# Associate the Public Route Table with the Public Subnet
resource "aws_route_table_association" "public_subnet_association" {
  subnet_id      = aws_subnet.public_subnet.id
  route_table_id = aws_route_table.public_route_table.id
}

output "vpc_id" {
  value = aws_vpc.three_tier.id
  
}

output "public_subnet_id" {
  value = aws_subnet.public_subnet.id
  
}

output "private_subnet_server_id" {
  value = aws_subnet.private_subnet_server.id
}

output "private_subnet_database_id" {
  value = aws_subnet.private_subnet_database.id
  
}