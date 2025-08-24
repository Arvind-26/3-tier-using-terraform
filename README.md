# 3-Tier Architecture Deployment with Terraform 🚀

## Overview 📦

A Terraform project to deploy a scalable and secure three-tier web application architecture on AWS, following best DevOps practices. This setup allows you to provision infrastructure for Production, Staging, or Testing environments easily and repeatably.

- **Presentation Tier** (Web) 🌐
- **Application Tier** (App) ⚙️
- **Database Tier** (DB) 🗄️

## Features ✨

- Modular and reusable code
- Separation of Web, App, and DB layers for security and scalability
- Auto-scaled Web & App layers
- Load Balancer configuration
- Private and public subnets
- Bastion Host & NAT Gateway for secured access
- Relational Database (e.g., MySQL/Postgres) in private subnet

## Architecture Diagram 🏗️

text
        +------------------+
        |  Load Balancer   |
        +------------------+
                |
      +---------------------+
      |  Web Tier (Public)  |
      +---------------------+
                |
    +-----------------------+
    | App Tier (Private ASG)|
    +-----------------------+
                |
     +--------------------+
     |   Database Tier    |
     |  (Private Subnet)  |
     +--------------------+

## Prerequisites 📝

- Terraform `1.x`
- AWS Account 🔑
- AWS CLI configured (`aws configure`) ⚙️

## Getting Started 🚦

1. **Clone the Repository**  
git clone https://github.com/Arvind-26/3-tier-using-terraform.git
cd 3-tier-using-terraform

2. **Configure your variables**  
Edit `terraform.tfvars` for custom parameters.

3. **Initialize Terraform**  
terraform init

4. **Preview Plan**  
terraform plan

5. **Apply to Provision Infrastructure**  
terraform apply

## Project Structure 🗂️

- `main.tf` — Entry point
- `variables.tf` — Parameter input
- `outputs.tf` — Useful outputs
- `modules/` — Terraform modules for VPC, EC2, RDS, etc.

## Clean Up 🧹

Remove resources when finished:
terraform destroy
