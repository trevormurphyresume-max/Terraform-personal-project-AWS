########################################################
# ROOT MAIN.TF
# Orchestrates VPC-A, VPC-B, EC2, ALB, ASG, SNS, Peering
########################################################

terraform {
  required_version = "> 1.5.0."
  required_providers {
    aws = {
      source = "Hashicorp/aws"
      version = "~> 5.0"
  }
}

# Setting up S3 Bucket that will contain Terraform files
# S3 Bucket
# Bucket = "Terraform-bucket"
# key = "aws-infr/terraform.tfstate"
# region = us -east-1"
#}

provider "aws" {
  region = var.aws_region
}

########################################################
# SNS TOPIC (shared — alerts for both VPCs)
########################################################

module "sns" {
  source              = "./modules/vpc
  alert_email         = var.alert_email
  enviroment          = var.enviroment
}
########################################################
# VPC-A
########################################################

module "vpc_a" {
  source              ="./modules/vpc"
  vpc_name            ="VPC-A"
  vpc_cidr            =var.vpc_a_cidr
  az_1                =var.az_1
  az_2                =var.az_2
  public_subnet_1_cidr= var.vpc_a_public_subnet_1_cidr
  public_subnet_2_cidr= var.vpc_a_public_subnet_2_cidr
  private_subnet_1_cidr= var.vpc_a_private_subnet_1_cidr
  private_subnet_2_cidr= var.vpc_a_private_subnet_2_cidr
  enviroment           = var.enviroment
  }
