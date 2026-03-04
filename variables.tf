variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-west-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "public_subnet_az" {
  description = "Availability zone for the public subnet"
  type        = string
  default     = "eu-west-1a"
}

variable "project_name" {
  description = "Project name"
  type        = string
  default     = "demo"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_image" {
  description = "Docker image for the application"
  type        = string
  default     = "chentex/go-rest-api:latest"
}

variable "app_port" {
  description = "Application port exposed by the container"
  type        = number
  default     = 8080
}

variable "alb_listener_port" {
  description = "External HTTP for LB listener"
  type        = number
  default     = 80
}


