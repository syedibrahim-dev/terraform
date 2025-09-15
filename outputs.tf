output "wordpress_public_ip" {
  value       = module.wordpress.wordpress_public_ip
}

output "wordpress_url" {
  value       = "http://${module.wordpress.wordpress_public_ip}"
}

output "vpc_id" {
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value       = module.vpc.public_subnet_ids
}

