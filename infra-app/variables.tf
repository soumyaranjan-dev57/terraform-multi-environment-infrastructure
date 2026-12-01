variable "env" {
  description = "this is the environment  for my infra"
  type = string
} 
variable "bucket_name" {
  description = "this is my bucket name for infra"
  type = string
}
variable "instance_count" {
  description = "this is the number of ec2 instance" 
  type = number
}
variable "instance_type" {
  description = "this is the instance type"
  type = string
}
variable "ec2_ami_id" {
  description = "this is the ami id"
  type = string
}
variable "hash_key" {
  description = "this is the hash key"
  type = string
}

