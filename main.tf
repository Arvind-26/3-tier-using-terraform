terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
  profile = "bigprofile"
}

resource "tls_private_key" "new_instance_key" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "new_instance_key_pair" {
  key_name   = "mykeypair"
  public_key = tls_private_key.new_instance_key.public_key_openssh
}

resource "local_file" "new_instance_key_file" {
  content         = tls_private_key.new_instance_key.private_key_pem
  filename        = "${path.module}/mykeypair.pem"
  file_permission = "0400"
}

module "vpc" {
  source = "./module/vpc"
  vpc_cidr = var.vpc_cidr
}

module "web" {
  source = "./module/web"
  ami = var.ami
  instance_type = var.instance_type
  public_subnet_id = module.vpc.public_subnet_id
  web_sg_id = module.security.web_sg_id
}

module "app" {
  source = "./module/app"
  ami = var.ami
  instance_type = var.instance_type
  private_subnet_server_id = module.vpc.private_subnet_server_id
  app_sg_id = module.security.app_sg_id
}

module "security" {
  source = "./module/security"
  vpc_id = module.vpc.vpc_id
}

module "db" {
  source = "./module/db"
  private_subnet_database_id = module.vpc.private_subnet_database_id
  private_subnet_server_id = module.vpc.private_subnet_server_id
  db_sg_id = module.security.db_sg_id
  db_username = var.db_username
  db_password = var.db_password
}