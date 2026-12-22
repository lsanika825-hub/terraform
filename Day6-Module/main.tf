module "vpc" {
    source = "./module/vpc"
    vpc_cidr = "10.0.0.0/16"
    public_cidr = "10.0.0.0/22"
    private_cidr = "10.0.4.0/22"
    public_az = "us-west-2a"
    private_az = "us-west-2b"
    sg_name = "my_security_group"
    http_port = 80 
}

module "ec2" {
    source = "./module/ec2"
    ami = "ami-0d8b9c31ac1c908f3"
    instance_type = "t3.micro"
    key_name = "sanika"
    public_subnet = module.vpc.public_subnet_id
    private_subnet = module.vpc.private_subnet_id
    sg_id = module.vpc.sg_id
}
