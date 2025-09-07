#1. Basic Provider Setup
#Scenario:
#You are tasked with managing AWS infrastructure in us-east-1 region.
#Task:
#Configure the AWS provider using Terraform.
#Use variables for region and profile.



terraform{
	required_providers{
		aws = {
			source = "hashicorp/aws"
			version = "~> 5.0"
		}
	}
}

variable "REGION" {
	default = "us-east-1"
	description = "aws region"
	type = string
}

variable "PROFILE"{
	default = "aws-cr"
	description = "profile of aws"
	type = string
}

provider "aws" {
	region = var.REGION
	profile = var.PROFILE
}