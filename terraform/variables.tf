variable "aws_region" {
  type        = string
  description = "AWS region to deploy into."
  default     = "eu-central-1"
}

variable "project_name" {
  type        = string
  description = "Project name prefix for tagging and resource naming."
  default     = "gitops-k3s"
}

variable "admin_cidr" {
  type        = string
  description = "Your public IP in CIDR notation for SSH access (example: 203.0.113.10/32)."
}

variable "ssh_public_key_path" {
  type        = string
  description = "Path to the SSH public key that will be installed on the EC2 instance."
  default     = "~/.ssh/gitops-k3s.pub"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type (keep t3.micro for cost)."
  default     = "t3.micro"
}

variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.0.1.0/24"
}
