#to create vpc
resource "aws_vpc" "myvpc" {
    cidr_block = var.cidr_block
    tags = {
      Name = "custom-vpc"
    }
 
}
#to create websubnet
resource "aws_subnet" "web-subnet" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = var.web_cidr
  tags = {
    Name="web-subnet"
  }
  map_public_ip_on_launch=true
  availability_zone = var.web-az
}
#to create appSubnet
resource "aws_subnet" "app-subnet" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = var.app_cidr
  tags = {
    Name="app-subnet"
  }
  map_public_ip_on_launch=false
  availability_zone = var.app-az
}
#to create dbsubnet
resource "aws_subnet" "db-subnet" {
  vpc_id = aws_vpc.myvpc.id
  cidr_block = var.db_cidr
  tags = {
    Name="db-subnet"
  }
  map_public_ip_on_launch=false
  availability_zone = var.db-az
}
#to create subnet-group for RDS
resource "aws_subnet_group" "my-subnet-group" {
    name = "my-subnet-group"
    subnet_ids = [aws_subnet.app-subnet.id,aws_subnet.db-subnet.id]
    tags = {
        Name = "my-subnet-group"
    }
  
}

output "vpc_id" {
    value=aws_vpc.myvpc.id 
}

output "web-sub-id" {
    value=aws_subnet.web-subnet.id 
}

output "app-sub-id" {
    value=aws_subnet.app-subnet.id 
}

output "db-sub-id" {
    value=aws_subnet.db-subnet.id
  
}

output "subnet-grp-id" {
    value=aws_subnet_group.my-subnet-group.id
  
}
