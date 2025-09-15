variable "db_config" {
  description = "Database instance configuration"
  type = object({
    name           = string
    user           = string
    password       = string
    ami_id         = string
    instance_type  = string
    egress_rules   = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  })
}

variable "wordpress_config" {
  description = "WordPress EC2 instance configuration"
  type = object({
    sg_name             = string
    ami_id              = string
    instance_type       = string
    associate_public_ip = bool
    key_name            = string

    http_ingress_rules = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))

    ssh_ingress_rules = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))

    egress_rules = list(object({
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  })
}
variable "networking_config" {
  description = "Networking configuration for VPC and subnets"
  type = object({
    vpc_cidr           = string
    public_subnets     = list(string)
    private_subnets    = list(string)
    availability_zones = list(string)

    enable_dns_support   = bool
    enable_dns_hostnames = bool

    vpc_tags = map(string)
    igw_tags = map(string)
    public_subnet_tags  = map(string)
    private_subnet_tags = map(string)
  })
}



variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
}

variable "aws_profile" {
  description = "AWS CLI profile to use"
  type        = string
}
