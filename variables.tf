variable "region" {
  description = "AWS region"
  default     = "ap-south-1"
}

variable "client_name" {
  description = "Client name"
  default     = "Flipkart_k8s"
}

variable "environment" {
  description = "Environment name"
  default     = "dev"
}

variable "availability_zone" {
  description = "Availability Zone"
  default     = "ap-south-1a"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  default = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  default = "10.0.2.0/24"
}

variable "db_subnet_cidr" {
  default = "10.0.3.0/24"      # DB subnet 1 IP range
}

variable "db1_subnet_cidr" {
  default = "10.0.4.0/24"      # DB subnet 2 IP range
}

variable "db_az1" {
  default = "ap-south-1a"      # AZ for DB subnet 1
}

variable "db_az2" {
  default = "ap-south-1c"      # AZ for DB subnet 2
}
