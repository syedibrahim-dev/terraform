variable "ami_id" {
  description = "AMI ID for the DB instance"
  type        = string
}

variable "instance_type" {
  description = "Instance type for DB instance"
  type        = string
}

variable "private_subnet_id" {
  description = "Private subnet ID where DB will be launched"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where DB instance is deployed"
  type        = string
}

variable "wordpress_sg_id" {
  description = "Security group ID of the WordPress instance (for MySQL and SSH access)"
  type        = string
}

variable "db_ingress_rules" {
  description = "List of ingress rules for DB SG"
  type = list(object({
    from_port       = number
    to_port         = number
    protocol        = string
    cidr_blocks     = optional(list(string))
    security_groups = optional(list(string))
  }))
}

variable "db_egress_rules" {
  description = "List of egress rules for DB SG"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "db_name" {
  description = "Database name for WordPress"
  type        = string
}

variable "db_user" {
  description = "Database username for WordPress"
  type        = string
}

variable "db_password" {
  description = "Database password for WordPress"
  type        = string
}
