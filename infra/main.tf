terraform {
    required_version = ">= 1.5.0"

    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "eu-central-1"
}

resource "aws_security_group" "web_sg" {
    name         = "portfolio-web-sg"
    description  = "Allow HTTP for Nginx and SSH for management"

    ingress {
        from_port    = 80
        to_port      = 80
        protocol     = "tcp"
        cidr_blocks  = ["0.0.0.0/0"]
    }

    ingress {
        from_port    = 22
        to_port      = 22
        protocol     = "tcp"
        cidr_blocks  = ["0.0.0.0/0"]
    }

    egress {
        from_port    = 0
        to_port      = 0
        protocol     = "-1"
        cidr_blocks  = ["0.0.0.0/0"]
    }
}

resource "aws_instance" "app_server" {
    ami           = "ami-0e872aee57663ae2d" 
  instance_type = "t2.micro"            

  vpc_security_group_ids = [aws_security_group.web_sg.id]

  tags = {
    Name        = "devops-portfolio-server"
    Environment = "production"
  }
}