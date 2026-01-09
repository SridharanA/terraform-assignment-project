# To setup a s3 bucket and push static files to it and allow for static webhosting

# steps
# 1.setup provider
provider "aws" {
    region = "ap-south-1"
    access_key = var.access_key1
    secret_key = var.secret_key1
}

# 2.setup resource => s3 bucket
resource "aws_s3_bucket" "bucket" {
    bucket = "terraform-assignment-project-gds"
}

# 3.set objectownership controls -> object owner preferred
resource "aws_s3_bucket_ownership_controls" "ownership" {
  bucket = aws_s3_bucket.bucket.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

# 4.Unblock public access for this bucket
resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.bucket.id

  block_public_acls       = false
  block_public_policy     = false
  ignore_public_acls      = false
  restrict_public_buckets = false
}

# 5.setup public read acess to bucket acl
resource "aws_s3_bucket_acl" "public_read_acl" {
  depends_on = [
    aws_s3_bucket_ownership_controls.ownership,
    aws_s3_bucket_public_access_block.public_access,
  ]

  bucket = aws_s3_bucket.bucket.id
  acl    = "public-read"
}

# 6.upload files to bucket

# file1 -> people-100.csv
resource "aws_s3_object" "object" {
bucket = aws_s3_bucket.bucket.id
key    = "people.csv"
source = "people-100.csv"

acl = "public-read"
content_type = "text/csv"
}