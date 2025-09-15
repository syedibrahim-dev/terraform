
resource "aws_security_group" "wordpress_sg" {
  name        = var.sg_name
  description = "Security group for WordPress EC2"
  vpc_id      = var.vpc_id

  dynamic "ingress" {
    for_each = var.http_ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  dynamic "ingress" {
    for_each = var.ssh_ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
    }
  }

  dynamic "egress" {
    for_each = var.egress_rules
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
    }
  }
}

resource "aws_instance" "wordpress" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  subnet_id                   = var.public_subnet_id
  vpc_security_group_ids      = [aws_security_group.wordpress_sg.id]
  associate_public_ip_address = var.associate_public_ip

  key_name = var.key_name 

  user_data = templatefile("${path.module}/userdata.sh", {
    db_name       = var.db_name
    db_user       = var.db_user
    db_password   = var.db_password
    db_private_ip = var.db_private_ip
  })
}

