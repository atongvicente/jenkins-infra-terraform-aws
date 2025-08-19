# Jenkins Infrastructure on AWS with Terraform

This project provisions a highly available Jenkins CI/CD server on AWS using Terraform. It sets up a complete networking environment with a public and private subnet architecture, an Application Load Balancer (ALB), and a bastion host for secure access.

## 🚀 Features

- VPC with public and private subnets across availability zones
- Internet Gateway and NAT Gateway configuration
- Security Groups for Jenkins, ALB, and Bastion Host
- IAM Role and Instance Profile for EC2 SSM access
- EC2 instances for Jenkins and a Bastion Host
- Application Load Balancer with HTTPS support
- SSH key pair for secure login
- Outputs Jenkins Public ALB and Bastion IP

---

## 🧰 Requirements

- [Terraform](https://www.terraform.io/downloads)
- AWS CLI with configured credentials
- SSH key pair (default path: `~/.ssh/id_rsa.pub`)
- A valid ACM certificate in `us-east-2` for HTTPS (ARN passed as a variable)

---

## 📁 File Structure

├── main.tf # Terraform AWS infrastructure
├── user_data.sh # Jenkins installation script
├── variables.tf # Input variables (including ACM cert ARN)
├── outputs.tf # Terraform outputs
└── README.md # Project documentation

✅ Usage

1. Clone the repository

git clone https://github.com/atongvicente/jenkins-infra-terraform-aws.git
cd jenkins-infra-terraform-aws

2. Initialize Terraform

terraform init

3. Review the execution plan

terraform plan -var="certificate_arn=your-acm-certificate-arn"

4. Apply the configuration

terraform apply -var="certificate_arn=your-acm-certificate-arn"

5. View outputs

After a successful run, Terraform will display:
Bastion public IP
Jenkins ALB DNS name
Jenkins private IP and instance ID
You can also run:
terraform output

6. Access Jenkins

- SSH into Bastion Host

	ssh -i ~/.ssh/id_rsa ec2-user@<bastion_ip>

- Navigate to Jenkins Web UI

	https://<ALB_DNS_NAME>
	
7. Destroy infrastructure

terraform destroy -var="certificate_arn=your-acm-certificate-arn"

🔐 Security Considerations
-- Replace AMI IDs with hardened, up-to-date ones.
-- Restrict security group rules to trusted IPs only.
-- Store secrets in AWS SSM Parameter Store or AWS Secrets Manager.
-- Ensure your ACM certificate is valid and auto-renewed.