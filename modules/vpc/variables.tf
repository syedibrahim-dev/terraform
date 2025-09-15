
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "enable_dns_support" {
  description = "Enable DNS support in the VPC"
  type        = bool
  default     = true
}

variable "enable_dns_hostnames" {
  description = "Enable DNS hostnames in the VPC"
  type        = bool
  default     = true
}

variable "vpc_name" {
  description = "Name tag for the VPC"
  type        = string
  default     = "wordpress-vpc"
}

variable "vpc_tags" {
  description = "Additional tags for the VPC"
  type        = map(string)
  default     = {}
}

variable "igw_name" {
  description = "Name tag for Internet Gateway"
  type        = string
  default     = "wordpress-igw"
}

variable "igw_tags" {
  description = "Additional tags for IGW"
  type        = map(string)
  default     = {}
}

variable "public_subnets" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
}

variable "private_subnets" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
}

variable "availability_zones" {
  description = "List of availability zones for subnets"
  type        = list(string)
}

variable "map_public_ip_on_launch" {
  description = "Auto-assign public IPs to instances in public subnets"
  type        = bool
  default     = true
}

variable "public_subnet_name" {
  description = "Prefix for public subnet Name tags"
  type        = string
  default     = "public-subnet"
}

variable "public_subnet_tags" {
  description = "Additional tags for public subnets"
  type        = map(string)
  default     = {}
}

variable "private_subnet_name" {
  description = "Prefix for private subnet Name tags"
  type        = string
  default     = "private-subnet"
}

variable "private_subnet_tags" {
  description = "Additional tags for private subnets"
  type        = map(string)
  default     = {}
}

variable "public_rt_name" {
  description = "Name tag for public route table"
  type        = string
  default     = "public-rt"
}

variable "public_rt_tags" {
  description = "Additional tags for public route table"
  type        = map(string)
  default     = {}
}

variable "private_rt_name" {
  description = "Name tag for private route table"
  type        = string
  default     = "private-rt"
}

variable "private_rt_tags" {
  description = "Additional tags for private route table"
  type        = map(string)
  default     = {}
}

variable "nat_eip_name" {
  description = "Name tag for NAT EIP"
  type        = string
  default     = "nat-eip"
}

variable "nat_eip_tags" {
  description = "Additional tags for NAT EIP"
  type        = map(string)
  default     = {}
}

variable "nat_gw_name" {
  description = "Name tag for NAT Gateway"
  type        = string
  default     = "nat-gateway"
}

variable "nat_gw_tags" {
  description = "Additional tags for NAT Gateway"
  type        = map(string)
  default     = {}
}









