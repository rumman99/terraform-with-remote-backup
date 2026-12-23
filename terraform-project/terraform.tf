terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Uncomment after running `terraform apply` once to create the bucket
  backend "s3" {
    bucket       = "tf-remote-backend-rumman"
    key          = "tf-remote-backend/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
