variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project" {
  type    = string
  default = "multitier"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "az_count" {
  type    = number
  default = 2
}

variable "allowed_http_cidr" {
  description = "CIDR allowed to reach the ALB. Use \"<your-ip>/32\" to keep it private."
  type        = string
  default     = "0.0.0.0/0"
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "min_size" {
  type    = number
  default = 2
}

variable "max_size" {
  type    = number
  default = 4
}

variable "desired_capacity" {
  type    = number
  default = 2
}

variable "alert_email" {
  description = "Address that receives CloudWatch alarm emails (confirm the AWS email first). Empty = no emails."
  type        = string
  default     = ""
}
