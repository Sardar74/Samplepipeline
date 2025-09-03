provider "aws" {
  region     = "us-east-1"   # change if needed
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
}

resource "aws_instance" "example" {
  ami           = "ami-00ca32bbc84273381" # Amazon Linux 2 AMI in us-east-1
  instance_type = "t2.micro"
  key_name      = "test"            # change to your key pair

  tags = {
    Name = "Jenkins-Terraform-EC2"
  }
}

