terraform {
    required_providers{
        aws={
            source= "hashicorp/aws"
            version =  "6.28.0"
        }
    }

#.....................................state management ................................#    

    backend "s3" {
     bucket = "tsd"
     dynamodb_table = "terraform-dynamodb"
     key = "terraform.tfstate"
     region = "ap-south-1"
   } 
}