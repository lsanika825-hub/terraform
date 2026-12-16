#data "aws_security_group" "default_sg"{
   # name ="default"
#}

#resource "aws_instance" "ec2"{
 #   ami = "var.ami"
  #  instance_type = "var.instance_type"
   # key_name = "var.key_name"
    #vpc_security_group_ids = [data.aws_security_group.default_sg.id]
    #user_data = file("./user_data.sh")
    #tags={
     #   Name = "myserver"
    #}
    #root_block_device{
     #   volume_size = 10
      #  volume_type = "gp3"
    #}
#}


data "aws_security_group" "default_sg" {
  name = "default"
}

resource "aws_instance" "ec2" {
  ami           = var.ami
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [
    data.aws_security_group.default_sg.id
  ]

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = "myserver"
  }

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }
}
