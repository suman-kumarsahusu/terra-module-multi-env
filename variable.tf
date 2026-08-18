variable "env" {
   description = "module environment"
   type = string
}
variable "bucket_name" {
  description = "module bucket"
  type = string
}
variable "instance_count" {
  description = "ec2 no.of"
  type = number
}
variable "instance_type" {
  description = "ec2 type"
  type = string
}
variable "ec2_ami_id" {
  description = "ec2 ami id"
  type = string
}
variable "hash_key" {
  description = "hashkey"
  type = string
}