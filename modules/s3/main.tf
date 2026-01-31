# Private S3 bucket for application data storage
# Features: Versioning enabled for data protection, public access blocked for security
resource "aws_s3_bucket" "private" {
  bucket = var.s3_bucket_name

  tags = merge(
    var.tags,
    {
      Name = "eks-app-bucket"
    }
  )
}

resource "aws_s3_bucket_versioning" "private" {
  bucket = aws_s3_bucket.private.id

  versioning_configuration {
    status = "Enabled"
  }
}

# Prevent accidental public exposure of S3 data
resource "aws_s3_bucket_public_access_block" "private" {
  bucket = aws_s3_bucket.private.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
