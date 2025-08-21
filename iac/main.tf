provider "aws" {
  region = var.aws_region
}

module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "3.14.2"

  name = "taskapp-vpc"
  cidr = "10.0.0.0/16"

  azs             = slice(data.aws_availability_zones.available.names, 0, 3)
  public_subnets  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnets = ["10.0.101.0/24", "10.0.102.0/24", "10.0.103.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = true

  tags = var.common_tags
}

module "eks" {
  source          = "terraform-aws-modules/eks/aws"
  cluster_name    = "taskapp-eks"
  cluster_version = "1.24"
  subnets         = module.vpc.private_subnets

  node_groups = {
    taskapp_nodes = {
      desired_capacity = 3
      max_capacity     = 5
      min_capacity     = 1

      instance_type = "t3.medium"

      tags = merge(
        var.common_tags,
        { "Name" = "taskapp-node" }
      )
    }
  }

  tags = var.common_tags
}
