module "vpc" {
  source      = "./modules/vpc"
  common_tags = var.common_tags
}

module "ec2" {
  source = "./modules/ec2"

  project     = var.project
  environment = var.environment

  allowed_ssh_cidrs = var.allowed_ssh_cidrs
  public_key_path   = var.public_key_path
  common_tags       = var.common_tags

  subnet_id = module.vpc.public_subnet_id
  vpc_id    = module.vpc.vpc_id

  sg_name       = "${var.project}-${var.environment}-sg"
  key_name      = "${var.project}-${var.environment}-key"
  instance_type = "t3.micro"
}

