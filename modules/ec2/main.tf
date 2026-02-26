resource "aws_security_group" "ssh_sg" {
  name   = var.sg_name
  vpc_id = var.vpc_id
  tags   = var.common_tags
  dynamic "ingress" {
    for_each = var.allowed_ssh_cidrs
    content {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = [ingress.value]
      description = "SSH from allowed CIDR"
    }

  }
}

resource "aws_key_pair" "deployer" {
  key_name   = var.key_name
  public_key = file(var.public_key_path)
  tags       = var.common_tags
}

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

resource "aws_instance" "app" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = [aws_security_group.ssh_sg.id]
  key_name                    = aws_key_pair.deployer.key_name
  associate_public_ip_address = false
  tags = merge(
    var.common_tags,
    {
      Name = "dhruvi-secure-ec2"
  })
}

resource "aws_eip" "elastic_ip" {
  domain   = "vpc"
  instance = aws_instance.app.id
  tags     = var.common_tags
}

resource "aws_eip_association" "eip_assoc" {
  instance_id   = aws_instance.app.id
  allocation_id = aws_eip.elastic_ip.id
}


# data "aws_api_gateway_api_key" "name" {
#   name              = "my-api-key"
#   id                = "12345678-1234-1234-1234-123456789012"
#   value             = "my-secret-api-key"
#   created_date      = "2024-01-01T00:00:00Z"
#   last_updated_date = "2024-01-01T00:00:00Z"
#   enabled           = true
#   tags = {
#     name = "Dhruvi"
#   }
# }   
