# Launch an EC2 Instance in the Private Subnet for Application Server
resource "aws_instance" "app_server" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_server_id
  vpc_security_group_ids = [var.app_sg_id] 
  tags = {
    Name = "app-server"
  }
}

output "instance_id" {
  value = aws_instance.app_server.id
}