resource "aws_dynamodb_table" "terraform-dynamodb" {
  name = "${var.env}-terraform-dynamodb"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = var.hash_key

  attribute {
    name= var.hash_key
    type = "S"
  }

  tags =  {
    Name = "${var.env}-terraform-dynamodb  "
    Environment= var.env
  }
}