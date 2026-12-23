variable "aws_instance_type" {
  default = "t3_micro"
  type    = string
}

variable "aws_root_storage_size" {
  default = 15
  type    = number
}

variable "aws_instance_ami_id" {
  default = "ami-02a81e6fef210ed9e"
  type    = string
}

variable "env" {
  default = "dev"
  type    = string
}
