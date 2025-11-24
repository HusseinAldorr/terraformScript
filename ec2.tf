locals {
  ubuntu_ami = "ami-0fc5d935ebf8bc3bc" # Ubuntu 22.04 LTS for us-east-1
}

# BACKEND EC2
resource "aws_instance" "backend" {
  ami           = local.ubuntu_ami
  instance_type = var.instance_type

  subnet_id                   = data.aws_subnets.default.ids[0]
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.backend_sg.id]

  root_block_device {
    volume_size = 8
  }

  tags = {
    Name = "backend-ec2"
  }
}



# FRONTEND EC2
resource "aws_instance" "frontend" {
  ami           = local.ubuntu_ami
  instance_type = var.instance_type

  subnet_id                   = data.aws_subnets.default.ids[1]
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.frontend_sg.id]

  root_block_device {
    volume_size = 8
  }

  tags = {
    Name = "frontend-ec2"
  }
}
