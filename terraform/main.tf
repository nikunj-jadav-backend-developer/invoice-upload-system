terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

#################################################
# S3 Bucket
#################################################

resource "aws_s3_bucket" "invoice_bucket" {
  bucket = var.bucket_name

  tags = {
    Name        = "Invoice Upload Bucket"
    Environment = "dev"
    Project     = "invoice-upload-system"
    ManagedBy   = "terraform"
  }
}

#################################################
# Bucket Versioning
#################################################

resource "aws_s3_bucket_versioning" "invoice_bucket_versioning" {
  bucket = aws_s3_bucket.invoice_bucket.id

  versioning_configuration {
    status = "Enabled"
  }
}

#################################################
# Block Public Access
#################################################

resource "aws_s3_bucket_public_access_block" "invoice_bucket_public_access" {
  bucket = aws_s3_bucket.invoice_bucket.id

  block_public_acls       = true
  ignore_public_acls      = true
  block_public_policy     = true
  restrict_public_buckets = true
}

#################################################
# Server Side Encryption
#################################################

resource "aws_s3_bucket_server_side_encryption_configuration" "invoice_bucket_encryption" {
  bucket = aws_s3_bucket.invoice_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}