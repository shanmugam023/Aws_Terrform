locals {
  common_tags = {
    Client     = var.client_name
    Environment = var.environment
    ManagedBy  = "Terraform"
  }
}
