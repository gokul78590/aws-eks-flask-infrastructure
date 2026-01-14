# Testing AWS EKS Flask Application Deployment

This project demonstrates how to set up a containerized Python Flask application on AWS using Terraform, EKS, and S3. Below are the steps performed, with actual images and explanations for each stage of the process.

---

## 1. EKS Cluster Creation
![EKS Cluster](./images/eks-cluster.png)
*Created an EKS cluster (`my-flask-api-cluster`) with Kubernetes version 1.28. The cluster is active and ready for workloads.*

---

## 2. S3 Bucket for Static Assets
![S3 Bucket](./images/s3-bucket.png)
*Uploaded static assets (`index.html`, `aws_logo.png`) to the S3 bucket (`my-static-site-unique-789`). This can be used for static website hosting or storing application assets.*

---

## 3. IAM User and Permissions
![IAM User](./images/iam-user.png)
*Created an IAM user (`Gokul`) and attached necessary policies, including `AdministratorAccess`, to allow management of AWS resources and EKS.*

---

## 4. Kubeconfig Setup
![Kubeconfig CLI](./images/kubeconfig-cli.png)
*Configured local kubeconfig using the AWS CLI to interact with the EKS cluster:*
```sh
aws eks update-kubeconfig --region us-east-1 --name my-flask-api-cluster
```

---

## 5. EKS Public Endpoint
![EKS Public Endpoint](./images/eks-public-endpoint.png)
*Enabled public access to the EKS API server for easier access from your local machine.*

---

## 6. IAM Access Entry
![IAM Access Entry](./images/iam-access-entry.png)
*Created an IAM access entry to allow your IAM user or role to interact with the EKS cluster.*

---

## 7. Access Policy for EKS
![Access Policy](./images/access-policy.png)
*Optionally added access policies to control the scope of access for the IAM principal.*

---

## 8. Access Entries Overview
![Access Entries](./images/access-entries.png)
*Overview of IAM access entries configured for the EKS cluster.*

---

## 9. Public Endpoint Confirmation
![Public Endpoint](./images/public-endpoint.png)
*Confirmed that the EKS API server endpoint is set to public, allowing external access.*

---

## 10. Node Group Creation
![Node Group](./images/node-group.png)
*Created a node group (`flask_node_group`) to provide compute resources for running Kubernetes workloads. This is the final step, confirming the cluster is ready for application deployment.*

---

