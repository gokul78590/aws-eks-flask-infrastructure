provider "aws"{
    region ="us-east-1"
}

module "vpc"{
    source="./modules/vpc"
}

module "iam"{
    source="./modules/iam"
}

module "eks"{
    source="./modules/eks"
    vpc_id = module.vpc.vpc_id
    subnet_ids = module.vpc.public_subnets
}

module "s3"{
    source="./modules/s3"

}

module "ec2"{
    source="./modules/EC2"
}