variable "vpc_id" {
  description = "VPC ID for the EKS cluster"
  type        = string
}

variable "subnet_ids" {
  description = "Subnet IDs for the EKS cluster"
  type        = list(string)
}

module "eks"{
    source ="terraform-aws-modules/eks/aws"
    version = "~> 20.0"
    cluster_name="my-flask-api-cluster"
    cluster_version="1.28"
    subnet_ids=var.subnet_ids
    vpc_id=var.vpc_id
    enable_irsa=true
}

