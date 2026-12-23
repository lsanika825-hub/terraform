resource "aws_instance" "public_instance" {
    ami = var.ami 
    instance_type = var.instance_type
    key_name = var.key_name 
    vpc_security_group_ids = [var.sg_id]
    subnet_id =  var.public_subnet
    associate_public_ip_address = true 
    user_data = file("${path.module}/user_data.sh")
    tags = {
      Name = "public_instance"
    }
}

resource "aws_instance" "private_instance" {
    ami = var.ami 
    instance_type = var.instance_type
    key_name = var.key_name
    vpc_security_group_ids = [var.sg_id]
    subnet_id = var.private_subnet
    tags = {
      Name = "private_instance"
    }
}
