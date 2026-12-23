resource "aws_instance" "ec2" {
  ami           = "ami-0d8b9c31ac1c908f3"
  instance_type = "t2.micro"
  key_name      = "sanika"
  tags = {
    Name = "ec2-instance"
  }
}