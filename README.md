# AWS Infrastructure with Terraform

AWS infrastructure provisioned with Terraform, using an S3 bucket as the remote state backend.

## Project structure

```text
.
├── terraform-project/        # AWS infrastructure
│   ├── ec2.tf
│   ├── s3.tf
│   ├── vpc.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── provider.tf
│   ├── terraform.tf
│   └── imports.tf.bak        # import temp file
├── tf-remote-backend/        # bootstraps the tfstate bucket in aws s3
│   ├── s3.tf
│   ├── providers.tf
│   └── terraform.tf
└── README.md
```

Each folder is a separate Terraform configuration with its own `.gitignore` and `.terraform.lock.hcl`.

## Resources

- EC2
- S3
- VPC: subnets, route tables and gateways
- Security groups
- EKS (planned, not added yet)

## State locations

| Configuration | State path |
|---|---|
| Bootstrap (tf-remote-backend/) | `s3://tf-remote-backend-rumman/bootstrap-s3-created-remote/` | 
| Main project (terraform-project/) | `s3://tf-remote-backend-rumman/tf-remote-backend/` |

## Requirements

- Terraform
- AWS CLI, configured with `aws configure`
- AWS permissions to create the resources above

## Usage

### 1. Bootstrap the backend (first time only)

The bucket must exist before Terraform can store state in it.

1. In `tf-remote-backend/`, comment out the `backend "s3"` block.
2. Create the bucket:

   ```bash
   cd tf-remote-backend
   terraform init
   terraform apply
   ```

3. Uncomment the `backend "s3"` block and move the local state into the bucket:

   ```bash
   terraform init -migrate-state
   cd ..
   ```

If the bucket already exists, skip these steps.

### 2. Create the infrastructure

```bash
cd terraform-project
terraform init
terraform plan
terraform apply
```

## Clean up

```bash
cd terraform-project
terraform destroy
```

<!-- Keep the backend bucket while any configuration still stores state in it.

Created s3 bucket named:"tf-remote-backend-rumman" for "terraform-project" tfstate file using "tf-remote-backend" boostrap, also "tf-remote-backend" tfstate file is saved in same s3 bucket after created its own bucket.

s3:/tf-remote-backend-rumman/bootstrap-s3-created-remote/ <!-- for its own remote tfstate -->
<!-- 
s3:/tf-remote-backend-rumman/tf-remote-backend/ <!-- the tf project one --> -->
<!-- 
Creating with Terraform: EC2, S3, VPC:subnets,Routing,gateways,Security Groups, EKS(not added yet) --> -->
