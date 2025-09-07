#4. Security Groups
#
#Scenario:
#Create a security group that allows HTTP (80) and SSH (22) only from a specific IP.
#Task:
#
#Use a variable for allowed IP.
#
#Attach this security group to EC2 instances created earlier.

terraform {
	required_providers {
		aws = {
			version = "5.3.0"
			source = "hashicorp/aws"
		}
	}
}

provider "aws" {
	region = "us-east-1"
	profile = "prod"
}

variable "sshport"{
	type = integer
	default = 22
}

variable "httpport"{
	type = integer
	default = 80
}
variable "allowedip" {
	type = string
	default = "10.16.1.23/32"
}

resource "aws_security_group" "asg" {
	name = "test_sg"
	description = "allow 80 and 22"
	ingress {
		from_port = var.sshport
		to_port = var.sshport
		protocol = "tcp"
		cidr_blocks = [var.allowedip]
	}
	ingress {
		from_port = var.httpport
		to_port = var.httpport
		protocol = "tcp"
		cidr_block = [var.allowedip]
	}
}

resource "aws_instance" "instance1" {
  instance_type = var.INSTANCETYPE 
  ami = var.AMIID
  key_name = var.keypair

  tags = {
    Environment = "Dev"
  }
  vpc_security_group_ids = [aws_security_group.asg.id]
}