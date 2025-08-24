# Launch an EC2 Instance in the Public Subnet
resource "aws_instance" "web_server" {
  ami                    = var.ami
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_id
  key_name               = "server"
  associate_public_ip_address = true
  vpc_security_group_ids = [var.web_sg_id]
  tags = {
    Name = "web-server"
  }
}

resource "null_resource" "web_server_exec" {
  provisioner "local-exec" {
    command = <<-EOT
      echo "Web Server Public IP: ${aws_instance.web_server.public_ip}" > public_ip_address.txt
      echo "Web Server Private IP: ${aws_instance.web_server.private_ip}" > private_ip_address.txt
      echo "Web Server Instance ID: ${aws_instance.web_server.id}" > instance_id.txt
    EOT
  }
  depends_on = [aws_instance.web_server]
}

resource "null_resource" "install_nginx" {
  provisioner "remote-exec" {
    inline = [
      "sudo apt update -y",
      "sudo apt install nginx -y",
      "sudo systemctl start nginx",
      "cd /var/www/html",
      "sudo rm *.html",
      "sudo sh -c \"echo '<h1>Welcome to the Web Server</h1>' >> index.html \""
    ]
    
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("~/Downloads/server.pem")
      host        = aws_instance.web_server.public_ip
      timeout     = "4m"
    }
  }
  depends_on = [aws_instance.web_server]
}

output "instance_id" {
  value = aws_instance.web_server.id

}
