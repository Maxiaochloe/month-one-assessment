variable "aws_region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-1"
}

variable "instance_type_web" {
  description = "Size of web servers"
  type        = string
  default     = "t3.micro"
}

variable "instance_type_db" {
  description = "Size of database server"
  type        = string
  default     = "t3.small"
}

variable "key_name" {
  description = "Name of the existing AWS key pair to use for SSH access to EC2 instances (create one in the AWS console if you don't have one)"
  type        = string
}

variable "my_ip" {
  description = "Your home IP address for SSH access to bastion (find it by googling 'what is my ip')"
  type        = string
}

variable "vpc_cidr" {
  description = "The IP range for our entire network"
  type        = string
  default     = "10.0.0.0/16"
}
