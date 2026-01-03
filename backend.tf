terraform {
  backend "s3" {
    bucket         = "k8s-flipkart-storage"
    key            = "flipkart/terraform.tfstate"  # path inside the bucket
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
