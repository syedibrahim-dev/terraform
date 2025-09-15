
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr           = var.networking_config.vpc_cidr
  public_subnets     = var.networking_config.public_subnets
  private_subnets    = var.networking_config.private_subnets
  availability_zones = var.networking_config.availability_zones

  enable_dns_support   = var.networking_config.enable_dns_support
  enable_dns_hostnames = var.networking_config.enable_dns_hostnames

  vpc_tags            = var.networking_config.vpc_tags
  igw_tags            = var.networking_config.igw_tags
  public_subnet_tags  = var.networking_config.public_subnet_tags
  private_subnet_tags = var.networking_config.private_subnet_tags
}


module "wordpress" {
  source = "./modules/ec2_wordpress"

  sg_name             = var.wordpress_config.sg_name
  vpc_id              = module.vpc.vpc_id
  ami_id              = var.wordpress_config.ami_id
  instance_type       = var.wordpress_config.instance_type
  public_subnet_id    = module.vpc.public_subnet_ids[0]
  associate_public_ip = var.wordpress_config.associate_public_ip
  key_name            = var.wordpress_config.key_name

  http_ingress_rules  = var.wordpress_config.http_ingress_rules
  ssh_ingress_rules   = var.wordpress_config.ssh_ingress_rules
  egress_rules        = var.wordpress_config.egress_rules

  db_name       = var.db_config.name
  db_user       = var.db_config.user
  db_password   = var.db_config.password
  db_private_ip = module.db.db_private_ip
}


module "db" {
  source            = "./modules/db"

  ami_id            = var.db_config.ami_id
  instance_type     = var.db_config.instance_type
  private_subnet_id = module.vpc.private_subnet_ids[0]
  vpc_id            = module.vpc.vpc_id
  wordpress_sg_id   = module.wordpress.wordpress_sg_id

  db_name           = var.db_config.name
  db_user           = var.db_config.user
  db_password       = var.db_config.password
  db_ingress_rules = [
    {
      from_port       = 3306
      to_port         = 3306
      protocol        = "tcp"
      security_groups = [module.wordpress.wordpress_sg_id]  
    },
    {
      from_port       = 22
      to_port         = 22
      protocol        = "tcp"
      security_groups = [module.wordpress.wordpress_sg_id] 
    }
  ]
  db_egress_rules   = var.db_config.egress_rules
}







