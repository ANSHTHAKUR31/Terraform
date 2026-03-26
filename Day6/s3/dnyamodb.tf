resource "aws_dynamodb_table" "my_dynamodb" {
  name = "ansh-terraform-prod-table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"

attribute  {
  name = "LockID"
  type="S"
}

tags = {
  Name="ansh-terraform-prod-table"
}


}