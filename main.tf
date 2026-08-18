module "dev-infra" {
  source = "./app-env-multi"
  env = "dev"
  bucket_name = "terra-bucket-suman-devops"
  instance_count= 1
  instance_type = "t3.micro"
  ec2_ami_id= "ami-01a00762f46d584a1"
  hash_key = "studentID"
}

module "prod-infra" {
  source = "./app-env-multi"
  env = "prod"
  bucket_name = "terra-bucket-suman-devops"
  instance_count= 2
  instance_type = "t3.micro"
  ec2_ami_id= "ami-01a00762f46d584a1"
  hash_key = "studentID"
}

module "str-infra" {
  source = "./app-env-multi"
  env = "str"
  bucket_name = "terra-bucket-suman-devops"
  instance_count= 1
  instance_type = "t3.micro"
  ec2_ami_id= "ami-01a00762f46d584a1"
  hash_key = "studentID"
}