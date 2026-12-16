#resource "aws_instance" "ec2"{
 #   ami = "ami-004dd039b50a07bdf"
    #key_name = "sanika-new"
    #vpc_security_group_ids = [sg-0882a838f5aa5dbe8]
    #root_block_device{
     #   volume_size=8
      #  volume_type="gp3"
    #}
    #tags = {
     #   Name = "my-server"
    #}
#}

#S3 bucket
#resource "aws_s3_bucket" "S3"{
 #   bucket = "devopsbysanika.cloud"
  #  tags = {
   #     Name = "devopsbysanika.cloud"
    #}
#}



resource "aws_instance" "ec2" {
    ami = "ami-0a2eca9ccbfc264a8"
    instance_type = "t3.micro"
    key_name = "sanika-new"
    vpc_security_group_ids = ["sg-0882a838f5aa5dbe8"]
    tags = {
        Name = "my-server"
    }
}

resource "aws_s3_bucket" "s3" {
    bucket = "devopsbysanika.cloud"
    tags = {
      Name = "devopsbysanika.cloud"
    }
}