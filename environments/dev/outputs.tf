output "vpc_id" {
  value = module.network.vpc_id
}

output "alb_url" {
  description = "Live URL of the Application Load Balancer"
  value       = "http://${module.app.alb_dns_name}"
}

output "asg_name" {
  value = module.app.asg_name
}
