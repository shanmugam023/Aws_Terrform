resource "aws_db_instance" "flipkart_postgres" {
  identifier          = "flipkart-postgres-db"
  engine              = "postgres"
  engine_version      = "17.6"  # or whichever you need
  instance_class      = "db.t3.micro"
  allocated_storage   = 20
  storage_type        = "gp3"
  username            = "root"
  password            = "Flipkart123!"
  db_subnet_group_name = aws_db_subnet_group.flipkart_db.name
  multi_az            = false
  publicly_accessible = false
  skip_final_snapshot = true
  db_name = "flipkartdb"

  tags = {
    Name        = "flipkart-postgres-db"
    Environment = "dev"
    Client      = "Flipkart_k8s"
  }
}
