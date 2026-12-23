module "vpc" {
    source = "./module/vpc"
    vpc_cidr = var.vpc_cidr
    public_cidr = var.public_cidr
    private_cidr = var.private_cidr
    public_az = var.public_az
    private_az = var.private_az 
}

module "sg" {
    source = "./module/sg"
    vpc_id = module.vpc.vpc_id
    sg_name = var.sg_name 
    sg_port = var.sg_port
}

module "ec2" {
    source = "./module/ec2"
    ami = var.ami 
    instance_type = var.instance_type
    key_name = var.key_name
    sg_id = module.sg.sg_id
    public_subnet = module.vpc.public_subnet_id
    private_subnet = module.vpc.private_subnet_id
}
