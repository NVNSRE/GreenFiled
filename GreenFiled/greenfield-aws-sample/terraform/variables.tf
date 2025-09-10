variable "aws_region" { default = "ap-south-1" }
variable "project" { default = "greenfield" }
variable "key_name" {}
variable "allowed_ssh_cidr" { default = "0.0.0.0/0" }
variable "db_username" { default = "admin" }
variable "db_password" {}
variable "instance_type" { default = "t2.micro" }
variable "db_instance_class" { default = "db.t3.micro" }