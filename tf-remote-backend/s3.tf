resource "aws_s3_bucket" "tf_remote_backend"{
	bucket = "tf-remote-backend-rumman"

	tags = {
		Name = "TF Remote Backend"
	}

	#prevent accidental deletion
	lifecycle {
   	 prevent_destroy = true
	}
}

resource "aws_s3_bucket_versioning" "tf_remote_backend" {
  bucket = aws_s3_bucket.tf_remote_backend.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_lifecycle_configuration" "tf_remote_backend" {
  bucket = aws_s3_bucket.tf_remote_backend.id

  rule {
    id     = "cleanup-old-state-versions"
    status = "Enabled"

    noncurrent_version_expiration {
      noncurrent_days = 90
      newer_noncurrent_versions = 10
    }
  }
}

