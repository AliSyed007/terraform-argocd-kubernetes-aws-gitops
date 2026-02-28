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
