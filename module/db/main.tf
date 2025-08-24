# Launch RDS instance in the Private Subnet for Database
resource "aws_db_instance" "db_instance" {
  identifier         = "three-tier-db"
  engine             = "mysql"
  engine_version     = "8.0"
  instance_class     = "db.t3.micro"
  allocated_storage  = 20
  storage_type       = "gp2"
  db_subnet_group_name = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [var.db_sg_id]
  username           = var.db_username
  password           = var.db_password
  skip_final_snapshot = true
  publicly_accessible = false
  tags = {
    Name = "three-tier-db"
  }
}

# Create a DB Subnet Group for RDS
resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "three-tier-db-subnet-group"
  subnet_ids = [var.private_subnet_database_id, var.private_subnet_server_id]
  tags = {
    Name = "three-tier-db-subnet-group"
  }
}

output "db_instance_endpoint" {
  value = aws_db_instance.db_instance.endpoint
}