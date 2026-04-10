terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-west-2"
}

resource "aws_s3_bucket" "lab_bucket" {
  bucket = "taytenphillips-terraform-lab-20260409"
}

output "bucket_name" {
  value = aws_s3_bucket.lab_bucket.bucket
}
