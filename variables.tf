variable "region" {
  description = "AWS region to deploy resources in"
  type        = string
  default     = "us-east-2"
}

variable "certificate_arn" {
  description = "ACM certificate ARN for the HTTPS listener on the ALB"
  type        = string
}

variable "instance_type_bastion" {
  description = "EC2 instance type for the bastion host"
  type        = string
  default     = "t2.micro"
}

variable "instance_type_jenkins" {
  description = "EC2 instance type for the Jenkins server"
  type        = string
  default     = "t2.medium"
}

variable "key_pair_name" {
  description = "Name of the existing EC2 key pair to use"
  type        = string
  default     = "jenkins-server-key"
}

variable "public_key_path" {
  description = "Path to the public key file used for SSH access"
  type        = string
  default     = "~/.ssh/id_rsa.pub"
}
