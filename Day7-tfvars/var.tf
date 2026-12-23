##vpc
variable "vpc_cidr" {}
variable "public_cidr" {}
variable "private_cidr" {}
variable "public_az" {}
variable "private_az" {}

##sg
variable "sg_name" {}
variable "sg_port" {}

##ec2
variable "ami" {}
variable "instance_type" {}
variable "key_name" {}