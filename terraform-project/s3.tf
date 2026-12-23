resource "aws_s3_bucket" "tf-bucket" {
  bucket = "tf-bucket-672283019949-ap-southeast-2"
}

resource "aws_s3_bucket" "test-bucket" {
  bucket = "test-bucket-672283019949-ap-southeast-2-an"
}

