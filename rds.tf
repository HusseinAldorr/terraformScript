# RDS Subnet group
resource "aws_db_subnet_group" "default_rds" {
  name       = "default-rds-subnets"
  subnet_ids = data.aws_subnets.default.ids
}


# MySQL 8 RDS Instance
resource "aws_db_instance" "mysql" {
  identifier              = "company-db"
  allocated_storage       = 20
  engine                  = "mysql"
  engine_version          = "8.0"
  instance_class          = "db.t3.micro"
  username                = var.db_username
  password                = var.db_password
  db_subnet_group_name    = aws_db_subnet_group.default_rds.name
  publicly_accessible     = false       # required by the task
  skip_final_snapshot     = true
  vpc_security_group_ids  = [aws_security_group.rds_sg.id]
}
