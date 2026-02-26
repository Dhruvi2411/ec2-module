variable "project" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "environment" {
  type = string
}

variable "allowed_ssh_cidrs" {
  type = list(string)
}

variable "public_key_path" {
  type = string
}

variable "common_tags" {
  type = map(string)
}

variable "sg_name" {
  type = string
}

variable "key_name" {
  type = string
}

variable "instance_type" {
  type = string
}

variable "vpc_id" {
  type = string
}
