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
