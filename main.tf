terraform {
  required_version = ">= 1.5.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "calculator_artifacts" {
  bucket        = "akshay-harness-calc-iac-${random_id.bucket_suffix.hex}"
  force_destroy = true

  tags = {
    Project     = "harness-calculator"
    ManagedBy   = "Harness-IaCM"
    Environment = "dev"
  }
}

output "s3_bucket_name" {
  description = "Provisioned AWS S3 bucket name"
  value       = aws_s3_bucket.calculator_artifacts.id
}
