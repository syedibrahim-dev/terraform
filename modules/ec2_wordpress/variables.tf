variable "sg_name" {
  description = "Name of the WordPress security group"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for the WordPress instance"
  type        = string
}

variable "ami_id" {
  description = "AMI ID for WordPress instance"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "public_subnet_id" {
  description = "Subnet ID to launch the WordPress EC2"
  type        = string
}

variable "associate_public_ip" {
  description = "Whether to associate public IP"
  type        = bool
}

variable "key_name" {
  description = "EC2 key pair name"
  type        = string
}

variable "http_ingress_rules" {
  description = "List of ingress rules for HTTP/HTTPS"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "ssh_ingress_rules" {
  description = "List of ingress rules for SSH access"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "egress_rules" {
  description = "List of egress rules"
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
  }))
}

variable "db_name" {
  description = "WordPress DB name"
  type        = string
}

variable "db_user" {
  description = "WordPress DB username"
  type        = string
}

variable "db_password" {
  description = "WordPress DB password"
  type        = string
  sensitive   = true
}

variable "db_private_ip" {
  description = "Private IP of the WordPress DB"
  type        = string
}
