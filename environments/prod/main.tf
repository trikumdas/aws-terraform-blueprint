module "network" {
  source = "../../modules/vpc"

  environment        = var.environment
  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
}

module "app" {
  source = "../../modules/compute-alb"

  environment         = var.environment
  vpc_id              = module.network.vpc_id
  alb_subnet_ids      = module.network.public_subnet_ids
  instance_subnet_ids = module.network.public_subnet_ids
  instance_type       = var.instance_type
  min_size            = var.min_size
  max_size            = var.max_size
  desired_capacity    = var.desired_capacity
}
