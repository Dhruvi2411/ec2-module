variable "aws_region" {
  description = "AWS Region"
  type        = string
  default     = "ap-south-1"

}

variable "environment" {
  description = "Environment Name"
  type        = string
  default     = "dev"
}

variable "project" {
  description = "Project Name"
  type        = string
  default     = "secure-ec2"
}

variable "public_key_path" {
  description = "Path to local SSH public key"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "Allowed CIDRs for SSH"
  type        = list(string)
  default = [
    "182.76.141.104/29",
    "115.112.142.32/29",
    "14.97.73.248/29"
  ]
}

variable "common_tags" {
  description = "Common tags applied to all resources"
  type        = map(string)
}
