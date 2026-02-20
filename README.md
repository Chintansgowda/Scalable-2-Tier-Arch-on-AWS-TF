# Scalable and Secure Two-Tier Web Application on AWS (Terraform)

---

##  Project Overview

This project provisions a **scalable, secure, and production-style two-tier web application architecture on AWS** using Terraform with a fully modular approach.

The infrastructure is designed to support multiple environments (`dev`, `stage`, `prod`) using Terraform workspaces and remote backend configuration.

---

##  Architecture Overview

### Flow

User → Route53 → CloudFront → Application Load Balancer → Auto Scaling Group (EC2) → RDS (Multi-AZ)

---

##  AWS Services Used

* **VPC** (Custom CIDR)
* **Public & Private Subnets (Multi-AZ)**
* **Internet Gateway**
* **NAT Gateway**
* **Security Groups**
* **Application Load Balancer (ALB)**
* **Auto Scaling Group (ASG)**
* **EC2 Instances (Web Tier)**
* **RDS (Multi-AZ Deployment)**
* **CloudFront (CDN)**
* **Route53 (DNS)**
* **ACM (SSL/TLS Certificates)**
* **Terraform Remote Backend (S3 + DynamoDB)**

---

##  Project Structure

```
Scalable-and-Secure-Two-tier-web-appn
│
├── Infrastructure
│   ├── backend.tf
│   ├── provider.tf
│   ├── main.tf
│   ├── variable.tf
│   ├── outputs.tf
│   ├── terraform.tfvars
│   ├── dev.tfvars
│   ├── stage.tfvars
│   ├── prod.tfvars
│   │
│   ├── modules
│   │   ├── VPC
│   │   ├── SG
│   │   ├── NAT
│   │   ├── Alb
│   │   ├── asg
│   │   ├── RDS
│   │   ├── CloudFront
│   │   ├── route53
│   │   └── Key
│   │
│   └── terraform.tfstate.d
│       ├── dev
│       ├── stage
│       └── prod
│
└── backend-bootstrap
    ├── main.tf
    ├── provider.tf
    ├── terraform.tfvars
    └── variable.tf
```

---

##  Security Architecture

* EC2 instances deployed in **private subnets**
* ALB deployed in **public subnets**
* RDS deployed in **private database subnets**
* NAT Gateway for outbound internet access
* Security Groups strictly control:

  * ALB → EC2 communication
  * EC2 → RDS communication
* HTTPS enabled using ACM certificate
* CloudFront handles public HTTPS traffic

---

##  Environment Strategy

This project supports multiple environments using:

* Terraform Workspaces
* Separate tfvars files

### Available Environments

* dev
* stage
* prod

### Example Usage

```bash
terraform workspace select dev
terraform apply -var-file=dev.tfvars
```

---

##  Deployment Steps

### 1️ Bootstrap Remote Backend

```
cd backend-bootstrap
terraform init
terraform apply
```

### 2️ Deploy Infrastructure

```
cd Infrastructure
terraform init
terraform workspace new dev
terraform apply -var-file=dev.tfvars
```

---

##  CDN Integration

CloudFront is configured to:

* Use ALB as origin
* Provide HTTPS using ACM certificate (us-east-1)
* Improve performance and global availability

---

##  Scalability Features

* Auto Scaling Group with dynamic scaling
* Multi-AZ deployment
* RDS Multi-AZ replication
* CloudFront caching

---

##  High Availability

* Multi-AZ public and private subnets
* Load balanced web tier
* Database failover (standby instance)

---

##  Key Design Principles

* Modular Terraform architecture
* Environment isolation
* Infrastructure as Code
* Production-grade security
* Scalable and highly available

---

##  Future Improvements

* Add AWS WAF
* Enable CloudFront logging
* Add monitoring via CloudWatch
* Add CI/CD pipeline
* Restrict ALB access to CloudFront only

---

##  Author

Chintan S

---

## 🏁 Conclusion

This project demonstrates a real-world implementation of a scalable and secure two-tier architecture using Terraform best practices, modular design, and AWS production-g
