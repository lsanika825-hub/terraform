#!/bin/bash
dnf update -y
dnf install httpd -y
systemctl start httpd.service
systemctl enable httpd.service
echo "<h1> Hello Terraform $HOSTNAME </h1>" > /var/www/html/index.html
systemctl restart httpd.service