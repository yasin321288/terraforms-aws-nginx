variable "aws_region" {
  type        = string
  description = "AWS region for all resources"

  validation {
    condition     = var.aws_region == "ap-south-1"
    error_message = "aws_region must be ap-south-1 (Mumbai) for this project."
  }
}

variable "environment" {
  type        = string
  description = "Environment tag value"
  default     = "development"
}

variable "application" {
  type        = string
  description = "Application tag value"
  default     = "myapp"
}

variable "cluster_name" {
  type        = string
  description = "EKS cluster name"
  default     = "myapp-eks-cluster"
}

variable "kubernetes_version" {
  type        = string
  description = "EKS Kubernetes version"
  default     = "1.29"

  validation {
    condition     = contains(["1.29", "1.30", "1.31"], var.kubernetes_version)
    error_message = "kubernetes_version must be one of: 1.29, 1.30, 1.31."
  }
}

variable "endpoint_public_access" {
  type        = bool
  description = "Enable EKS public API endpoint"
  default     = true
}

variable "endpoint_public_access_cidrs" {
  type        = list(string)
  description = "Allowed CIDRs for EKS public API endpoint"
  default     = ["0.0.0.0/0"]
}

variable "node_group_min_size" {
  type        = number
  description = "Managed node group minimum size"
  default     = 1
}

variable "node_group_max_size" {
  type        = number
  description = "Managed node group maximum size"
  default     = 2
}

variable "node_group_desired_size" {
  type        = number
  description = "Managed node group desired size"
  default     = 1
}

variable "node_instance_types" {
  type        = list(string)
  description = "Managed node group EC2 instance types"
  default     = ["t3.small"]

  validation {
    condition     = length(var.node_instance_types) > 0
    error_message = "node_instance_types must not be empty."
  }
}

variable "vpc_cidr_block" {
  type        = string
  description = "VPC CIDR block"
}

variable "private_subnet_cidr_blocks" {
  type        = list(string)
  description = "Private subnet CIDR blocks"

  validation {
    condition     = length(var.private_subnet_cidr_blocks) >= 2
    error_message = "private_subnet_cidr_blocks must have at least 2 subnets."
  }
}

variable "public_subnet_cidr_blocks" {
  type        = list(string)
  description = "Public subnet CIDR blocks"

  validation {
    condition     = length(var.public_subnet_cidr_blocks) >= 2
    error_message = "public_subnet_cidr_blocks must have at least 2 subnets."
  }
}