resource "aws_iam_role" "eks_role"{
    name="eksclusterrole"
    assume_role_policy=data.aws_iam_policy_document.eks_assume.json
}

data "aws_iam_policy_document" "eks_assume"{
    statement{
        actions=["sts:AssumeRole"]
        principals {
            type="Service"
            identifiers=["eks.amazonaws.com"]
        }
    }
}

resource "aws_iam_role_policy_attachment" "eks_attach"{
    role=aws_iam_role.eks_role.name
    policy_arn="arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

