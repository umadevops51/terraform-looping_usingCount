provider "aws" {
  region = "us-east-1"
  profile = "terraform-admin"
}

resource "aws_instance" "my_ec2" {
  count			= 3
  ami           = "ami-0c02fb55956c7d316" 
  instance_type = "t3.micro"

  tags = {
    Name = "MyTerraformEC2-${count.index + 1}"
  }
}

