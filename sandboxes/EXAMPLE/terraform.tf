# Sandbox Template — Copy this directory for each new department
#
# Quick start:
#   cp -r sandboxes/EXAMPLE sandboxes/marketing
#   ENV=sandboxes/marketing ./run.sh init
#   ENV=sandboxes/marketing ./run.sh plan
#   ENV=sandboxes/marketing ./run.sh apply
#
# All resources are auto-namespaced with the department name,
# so teams never collide.

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.92"
    }
  }
  required_version = ">= 1.2"
}

provider "aws" {
  region = var.aws_region
}