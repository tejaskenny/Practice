##2. Create EC2 Instances
#
#Scenario:
#Deploy 2 EC2 instances with a specific AMI and instance type.
#Task:
#
#Use variables for AMI ID, instance type, and key pair name.
#
#Tag the instances with Environment = "Dev".

terraform {
  required_providers{
    aws = {
      version = ">~ 5.0.4"
      source = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  profile = "cr-aws"
}

variable "AMIID" {
  type = string
  default = "ami-2dadasdaddsdfruwekkn23k"
  description = "ami id "
}
variable "INSTANCETYPE" {
  type = string
  default = "m5.xlarge"
  description = "instannce type"
}
variable "keypair" {
  type = string
  default = "accesskey"
}

resource "aws_instance" "instance1" {
  instance_type = var.INSTANCETYPE 
  ami = var.AMIID
  key_name = var.keypair

  tags = {
    Environment = "Dev"
  }
  
}