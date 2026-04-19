provider "aws" {
  region = "us-east-1"
}
resource "aws_key_pair" "demo_key" {
  key_name   = "demo_key"
  public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIG7j8uRPRMhUzfpKA/KaTFD6H2b0RZ1VWt12yqDIRwp5"
  
}
resource "aws_security_group" "demo_sg_1" {
  name        = "demo_sg_1"
  description = "Allow SSH and HTTP traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    ingress {
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        }
    ingress {
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }

}
resource "aws_instance" "demo_server"{
    ami = "ami-0ec10929233384c7f"
    instance_type = "t3.micro"

    vpc_security_group_ids = [aws_security_group.demo_sg_1.id]
    key_name = aws_key_pair.demo_key.key_name
    tags = {
        Name = "Demo Server"
    }

}
  