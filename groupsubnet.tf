resource "aws_db_subnet_group" "flipkart_db" {
  name       = "flipkart-db-subnet-group"
  description = "Subnet group for Flipkart RDS"
  subnet_ids = [
    aws_subnet.db.id,   # your private subnet 1
    aws_subnet.db1.id        # your private subnet 2 (or DB subnet)
  ]

  tags = {
    Name = "flipkart-db-subnet-group"
    Environment = "dev"
    Client = "Flipkart_k8s"
  }
}
