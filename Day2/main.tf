data "aws_security_group" "default_sg"{
    name ="default"
}

resource "aws_instance" "ec2"{
    ami = "var.ami"
    instance_type = "var.instance_type"
    key_name = "var.key_name"
    vpc_security_group_ids = [data.aws_security_group.default_sg]
    user_data = file["/root/terraform/Day2/data_user.sh"]
    tags {
        Name = "myserver"
    }
    root_block_device{
        volume_size = 10
        volume_type = "gp3"
    }
}