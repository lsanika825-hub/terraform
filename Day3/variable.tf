variable "ami" {
    default = "ami-0d8b9c31ac1c908f3"
    description = "ami id"
    type = string 
}

variable "instance_type" {
    default = "t3.micro"
}

variable "key_name" {
    default = "rohit"
}
