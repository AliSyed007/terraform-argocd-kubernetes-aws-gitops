# GitOps Kubernetes Platform on AWS (Terraform + K3s + Argo CD + GitHub Actions)

## Goals
- Terraform-only AWS provisioning
- Single-node K3s (t3.micro) bootstrapped via cloud-init
- No NAT Gateway, minimal cost
- Kubernetes API never exposed publicly (SSH tunnel only)
- NGINX Ingress (Traefik disabled)
- Argo CD GitOps delivery
- GitHub Actions CI builds and pushes image
- Demo app accessible via browser

## Phases
1) Local environment setup ✅
2) Terraform apply → EC2 + K3s via cloud-init
3) SSH-only Kubernetes API access via tunnel
4) Install NGINX Ingress
5) Install Argo CD
6) Deploy demo app manually
7) Convert to GitOps (Argo CD sync)
8) Add GitHub Actions CI/CD pipeline
9) Harden + limits + probes + cleanup
10) Recruiter-ready README + architecture diagram

# GitOps Kubernetes Platform on AWS
Terraform + K3s + ArgoCD + GitHub Actions

This project demonstrates a **secure GitOps platform running Kubernetes on AWS** with infrastructure fully provisioned using **Terraform** and application delivery managed by **ArgoCD**.

Key principles:

- Infrastructure as Code (Terraform)
- GitOps deployment model
- Secure Kubernetes API (SSH tunnel only)
- AWS Free Tier architecture
- Minimal attack surface

---

# Architecture Overview

```mermaid
flowchart LR

Developer[Developer Laptop\nWSL Ubuntu]

GitHub[(GitHub Repository\nGitOps Source of Truth)]

Terraform[Terraform]

AWS[(AWS eu-central-1)]

subgraph AWS_VPC["VPC 10.0.0.0/16"]
    subnet[Public Subnet\n10.0.1.0/24]

    EC2[EC2 t3.micro\nUbuntu 24.04]

    K3s[K3s Kubernetes\nControl Plane]

    ArgoCD[ArgoCD\nGitOps Controller]

end

Developer -- git push --> GitHub

Developer -- terraform apply --> Terraform
Terraform --> AWS

AWS --> subnet
subnet --> EC2

EC2 --> K3s
K3s --> ArgoCD

Developer -- SSH Tunnel\n127.0.0.1:6443 --> EC2
EC2 --> K3s

ArgoCD -- Watches --> GitHub
ArgoCD -- Deploys --> K3s
