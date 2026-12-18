data "aws_vpc" "default" {
    default = true
}

resource "aws_lb_target_group" "my_lb" {
  name     = "my-load-balancer"
  port     = 80
  protocol = "HTTP"
  vpc_id   = aws_vpc.default.id
  health_check {
    path                = "/"
  }
  tags = {
    Name = "my-load-balancer"
  }
}

##create security group for the load balancer
resource "aws_security_group" "lb_sg" {
  name        = "my_sg"
  description = "Security group for the load balancer"
  vpc_id      = aws_vpc.default.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
        from_port = 0
        to_port = 0
        protocol = "-1"
        cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
      Name = "my_sg"
  }
}

##create load balancer
resource "aws_lb" "my_lb" {
  name               = "my-load-balancer"
  internal           = false
  load_balancer_type = "application"
  security_groups    = [aws_security_group.lb_sg.id]
  subnets            = data.aws_subnet_ids.default.ids

  tags = {
    Name = "my-load-balancer"
  }
}

## create listener for the load balancer
resource "aws_lb_listener" "my_listener" {
  load_balancer_arn = aws_lb.my_lb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.my_lb.arn
  }
}

## create launch template for the EC2 instances
resource "aws_launch_template" "my_launch_template" {
  name_prefix   = "my-launch-template"
  image_id      = "ami-0d8b9c31ac1c908f3"
  instance_type = t3.micro
  key_name      = "sanika"
  vpc_security_group_ids = [aws_security_group.lb_sg.id]
  user_data = file("${path.module}/user_data.sh")
}

## create auto scaling group for the EC2 instances
resource "aws_autoscaling_group" "my_asg" {
  name                = "asg"
  desired_capacity     = 2
  max_size             = 3
  min_size             = 1
  vpc_zone_identifier  = data.aws_subnet_ids.default.ids
  health_check_type     = "ELB"
  target_group_arns      = [aws_lb_target_group.my_lb.arn]
  launch_template {
    id      = aws_launch_template.my_launch_template.id
    version = "$Latest"
  }
}