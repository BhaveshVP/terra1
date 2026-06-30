variable "region" {
  type    = string
  default = "ap-south-1"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}

variable "private_subnet-1_cidr" {
  type    = string
  default = "10.0.2.0/24"
}

variable "private_subnet-2_cidr" {
  type    = string
  default = "10.0.3.0/24"
}

variable "project_name" {
  type    = string
  default = "Terra-ach"
}

variable "key_name" {
  type    = string
  default = "Terra"
}

variable "enable_nat" {
  type    = bool
  default = true
}