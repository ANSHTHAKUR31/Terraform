resource "aws_s3_bucket" "my-bucket" {
  bucket = "ansh-terraform-prod-bucket"
   force_destroy = true
  tags = {
    name = "ansh-terraform-prod-bucket"
  }
}