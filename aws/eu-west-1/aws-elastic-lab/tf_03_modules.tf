module "network" {
  source = "../../modules/network"

  region = var.region
}

module "ec2" {
  source = "../../modules/ec2"

  key_pair_name           = "aws-elastic-lab-keypair"
  vpc_id                  = module.network.vpc_id
  public_subnet_a_id      = module.network.public_subnet_a_id
  public_subnet_b_id      = module.network.public_subnet_b_id
  aws_lb_target_group_arn = module.load_balancer.aws_lb_target_group_arn
  alb_sg_id               = module.load_balancer.alb_sg_id
}

module "load_balancer" {
  source = "../../modules/load-balancer"

  vpc_id             = module.network.vpc_id
  public_subnet_a_id = module.network.public_subnet_a_id
  public_subnet_b_id = module.network.public_subnet_b_id
}