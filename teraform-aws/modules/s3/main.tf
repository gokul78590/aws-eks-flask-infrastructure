resource "aws_s3_bucket" "frontend" {
  bucket = "my-static-site-unique-789" 

  tags = {
    Name = "S3StaticSite"
  }
}

resource "aws_s3_bucket_public_access_block" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

resource "aws_s3_bucket_ownership_controls" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_website_configuration" "frontend" {
  bucket = aws_s3_bucket.frontend.id

  index_document {
    suffix = "index.html"
  }

  error_document {
    key = "error.html"
  }
}

resource "aws_s3_object" "logo" {
  bucket = aws_s3_bucket.frontend.id
  key    = "aws_logo.png"
  source = "${path.module}/aws_logo.png"
  content_type = "image/png"
}

resource "aws_s3_object" "index" {
  bucket = aws_s3_bucket.frontend.id
  key    = "index.html"
  source = "${path.module}/index.html"
  content_type = "text/html"
}
