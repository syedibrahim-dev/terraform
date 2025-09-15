db_config = {
  name          = "wordpress"
  user          = "wp_user"
  password      = "wp_password"
  ami_id        = "ami-0c02fb55956c7d316"
  instance_type = "t2.micro"

  egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}

wordpress_config = {
  sg_name             = "wordpress-sg"
  ami_id              = "ami-0c02fb55956c7d316"
  instance_type       = "t2.micro"
  associate_public_ip = true
  key_name            = "ibrahims-keypair"

  http_ingress_rules = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]

  ssh_ingress_rules = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["154.192.59.47/32"] 
    }
  ]

  egress_rules = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
networking_config = {
  vpc_cidr           = "10.0.0.0/16"
  public_subnets     = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnets    = ["10.0.101.0/24", "10.0.102.0/24"]
  availability_zones = ["us-east-1a", "us-east-1b"]

  enable_dns_support   = true
  enable_dns_hostnames = true

  vpc_tags = {
    Name = "wordpress-vpc"
  }

  igw_tags = {
    Name = "wordpress-igw"
  }

  public_subnet_tags = {
    Environment = "dev"
    Tier        = "public"
  }

  private_subnet_tags = {
    Environment = "dev"
    Tier        = "private"
  }
}



aws_profile = "default"
aws_region = "us-east-1"