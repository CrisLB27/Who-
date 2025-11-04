###### VPC ######

resource "aws_vpc" "vpc_1" {
  cidr_block = var.vpc_1_cidr
  tags = {
    Name = var.vpc_1_name
  }
}

###### Subredes Publicas ######

resource "aws_subnet" "PublicSubnet1" {
  vpc_id                  = aws_vpc.vpc_1.id
  cidr_block              = var.subnets_cidr[0]
  map_public_ip_on_launch = true
  tags = {
    Name = var.subnets_name[0]
  }
}

resource "aws_subnet" "PrivateSubnet1" {
  vpc_id     = aws_vpc.vpc_1.id
  cidr_block = var.subnets_cidr[1]
  tags = {
    Name = var.subnets_name[1]
  }
}

###### Internet Gateway ######

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.vpc_1.id

  tags = {
    Name = var.igw_name
  }
}

###### Tabla se enrutamiento ######

resource "aws_route_table" "public_rt" {
  vpc_id = aws_vpc.vpc_1.id

  route {
    cidr_block = var.ingress_cidr
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "Public_Rtb_vpc_1"
  }
}

###### asociaciones de tabla se enrutamiento ######

resource "aws_route_table_association" "public_subnet1_assoc" {
  subnet_id      = aws_subnet.PublicSubnet1.id
  route_table_id = aws_route_table.public_rt.id
}

###### Grupos de seguridad ######

resource "aws_security_group" "sg_frontend" {
  name        = "sg_frontend"
  description = "sg frontend VPC security group"
  vpc_id      = aws_vpc.vpc_1.id

  ingress {
    description = "ssh access"
    from_port   = 22
    protocol    = "tcp"
    to_port     = 22
    cidr_blocks = [var.ingress_cidr]
  }

  ingress {
    description = "http access"
    from_port   = 80
    protocol    = "tcp"
    to_port     = 80
    cidr_blocks = [var.ingress_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = [var.ingress_cidr]
  }
  tags = {
    Name = "sg-frontend"
  }
}