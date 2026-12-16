terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }

  backend "s3" {
    bucket = "starttech-tfstate-915639744855"
    key    = "starttech/terraform.tfstate"
    region = "us-east-1"
  }
}

provider "aws" {
  region = var.aws_region
}

module "networking" {
  source = "./modules/networking"
}

module "eks" {
  source             = "./modules/eks"
  vpc_id             = module.networking.vpc_id
  private_subnet_ids = module.networking.private_subnet_ids
}

module "storage" {
  source = "./modules/storage"
}

module "database" {
  source                = "./modules/database"
  vpc_id                = module.networking.vpc_id
  private_subnet_ids    = module.networking.private_subnet_ids
  eks_security_group_id = module.eks.cluster_security_group_id
}

module "cdn" {
  source                         = "./modules/cdn"
  s3_bucket_id                   = module.storage.s3_bucket_id
  s3_bucket_arn                  = module.storage.s3_bucket_arn
  s3_bucket_regional_domain_name = module.storage.s3_bucket_regional_domain_name
  alb_dns_name                   = var.alb_dns_name
}
