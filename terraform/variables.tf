variable "aws_region" {
  default = "us-east-1"
}

variable "alb_dns_name" {
  description = "DNS name of the EKS Ingress ALB (update after K8s ingress deploys)"
  default     = "https://amazonaws.com"
}
