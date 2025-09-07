#5. S3 Bucket with Versioning
#
#Scenario:
#Create an S3 bucket for storing logs.
#Task:
#
#Enable versioning and server-side encryption.
#
#Use a variable for the bucket name.


variable "bucketname"{
	type = string
	default = "s3bucket"
}

data "aws_caller_identity" "current" {}

resource "aws_s3_bucket" "s3bucket" {
	
	bucket =  "${var.bucketname}-${data.aws_caller_identity.current.account_id}"
	versioning_configuration {
	 status = "Enabled"
	}

}

resource "aws_s3_bucket_server_side_encryption_configuration"  "sse" {
	bucket = aws_s3_bucket.s3bucket.id
	rule {
	apply_server_side_encryption_by_default {
		sse_algorithm = "AES256"
	}
	}
}