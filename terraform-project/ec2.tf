resource "aws_key_pair" "ec2_ssh_key" {
  key_name   = "ssh_key_tf"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "aws_default_vpc" "default" {

}

resource "aws_security_group" "my_security_group" {
  name        = "tf-sg"
  description = "this will add tf security group"
  vpc_id      = aws_default_vpc.default.id # interpolation

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "SSH open"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTP open"
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "HTTPS Open"
  }

  ingress {
    from_port   = 8000
    to_port     = 8000
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
    description = "flask app"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "all access open outbound"
  }

  tags = {
    Name = "tf-sg"
  }
}

resource "aws_instance" "ec2_tf" {
  for_each = tomap({
    ec2_tf1 = "t3.micro"
    ec2_tf2 = "t3.small"
  })
  key_name               = aws_key_pair.ec2_ssh_key.key_name
  vpc_security_group_ids = [aws_security_group.my_security_group.id]
  instance_type          = each.value              #var.aws_instance_type 
  ami                    = var.aws_instance_ami_id #ubuntu

  root_block_device {
    volume_size = var.env == "test" ? 20 : var.aws_root_storage_size
    volume_type = "gp3"
  }

  tags = {
    Name = each.key #"tf_ec2"
  }

  depends_on = [aws_security_group.my_security_group, aws_key_pair.ec2_ssh_key]
}

resource "aws_instance" "jenkin-practice-rumman" {
  ami                    = "ami-02a81e6fef210ed9e"
  instance_type          = "t3.small"
  key_name               = "jenkin-practice-rumman"
  vpc_security_group_ids = ["sg-0fd7ce32f7e6318ec"]

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }

  tags = {
    Name = "jenkins-practice"
  }
}
