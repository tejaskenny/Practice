#3. VPC and Subnets
#
#Scenario:
#Create a VPC with 2 public subnets and 2 private subnets.
#Task:
#
#Use variables for CIDR blocks.
#
#Output the VPC ID and subnet IDs.

terraform {
	required_providers {
		aws = {
			source = "hashicorp/aws"
			version = "~> 5.3.0"
		}
	}
}

provider "aws" {
	region = "us-east-1"
	profile = "prod"
}

variable "cidrblockvpc" {
	default = "10.0.0.0/16"
	type = string
}
variable "cidrblocksnet1" {
	default = "10.0.1.0/24"
	type = string
}
variable "cidrblocksnet2" {
	default = "10.0.2.0/24"
	type = string
}
variable "cidrblocksnet3" {
	default = "10.0.3.0/24"
	type = string
}
variable "cidrblocksnet4" {
	default = "10.0.4.0/24"
	type = string
}
resource "aws_vpc" "vpc1" {
	cidr_block = var.cidrblockvpc
	tags = {
		Name = "aws_vpc"
	}
}
resource "aws_subnet" "snet1" {
	vpc_id = aws_vpc.vpc1.id
	cidr_block = var.cidrblocksnet1
	map_ip_on_launch = true
}

resource "aws_subnet" "snet2" {
	vpc_id = aws_vpc.vpc1.id
	cidr_block = var.cidrblocksnet2
	map_ip_on_launch = true
}
resource "aws_subnet" "snet3" {
	vpc_id = aws_vpc.vpc1.id
	cidr_block = var.cidrblocksnet3
	map_ip_on_launch = false
}

resource "aws_subnet" "snet4" {
	vpc_id = aws_vpc.vpc1.id
	cidr_block = var.cidrblocksnet4
	map_ip_on_launch = false
}


resource "aws_internet_gateway" "igw" {
	vpc_id = aws_vpc.vpc1.id
}

resource "aws_route_table" "rtb" {
	vpc_id = aws_vpc.vpc1.id

	route {
		cidr_block = "0.0.0.0"
		gateway_id = aws_internet_gateway.igw.id
	}
	
}

resource "aws_route_table_association" "rtba1" {
	subnet_id = aws_subnet.subnet1.id
	route_table_id = aws_route_table.id
}

resource "aws_route_table_association" "rtba2" {
	subnet_id = aws_subnet.subnet2.id
	route_table_id = aws_route_table.id
}



resource "aws_eip" "eip" {
	domain  = vpc
}

resource "aws_nat_gateway" "ng" {
	allocation_id = aws_eip.eip.id
	subnet_id = aws_subnet.snet1.id

}

resource "aws_route_table" "rtnat" {
	vpc_id = aws_vpc.vpc1.id
	route{
	cidr_block = "0.0.0.0"
	nat_gateway_id = aws_nat_gateway.ng.id
	}
}

resource "aws_route_table_association" "rtanat" {
	route_table_id = aws_route_table.rtnat.id
	subnet_id = aws_subnet.snet3.id
}