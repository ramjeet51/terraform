# Terraform AWS Infrastructure Project

This project demonstrates creating AWS infrastructure using Terraform.

The project includes:

- VPC
- Public Subnet
- Internet Gateway
- Route Table
- Route Table Association
- Security Group
- EC2 Instances
- Elastic IP
- Variables
- Outputs

---

# Architecture

```text
AWS
│
└── VPC (10.0.0.0/16)
      │
      ├── Public Subnet (10.0.1.0/24)
      │
      ├── Internet Gateway
      │
      ├── Route Table
      │      │
      │      └── Route Table Association
      │
      ├── Security Group
      │      │
      │      ├── SSH Port 22
      │      └── HTTP Port 80
      │
      ├── EC2 Server-0
      │      │
      │      └── Elastic IP
      │
      └── EC2 Server-1
```

---

# Project Structure

```text
terraform-production/

├── main.tf
├── variables.tf
├── terraform.tfvars
├── outputs.tf
├── terraform.tfstate
├── terraform.tfstate.backup
└── .terraform/
```

---

# Terraform Files Explanation

## main.tf

Contains all AWS resources:

- Provider configuration
- Ubuntu AMI Data Source
- VPC
- Subnet
- Internet Gateway
- Route Table
- Security Group
- EC2
- Elastic IP

---

## variables.tf

Defines variables.

Example:

```hcl
variable "region" {
  type = string
}

variable "instance_type" {
  type = string
}
```

---

## terraform.tfvars

Stores values for variables.

Example:

```hcl
region = "us-east-1"

instance_type = "t2.micro"

vpc_cidr = "10.0.0.0/16"

subnet_cidr = "10.0.1.0/24"
```

---

## outputs.tf

Displays values after resource creation.

Example:

```hcl
output "instance_ids" {
  value = aws_instance.myserver[*].id
}
```

---

## terraform.tfstate

Terraform memory file.

Purpose:

- Tracks created resources
- Prevents duplicate creation
- Compares code with AWS resources

---

# AWS Resources Used

| Resource | Purpose |
|-----------|----------|
| VPC | Private network |
| Subnet | Small network inside VPC |
| Internet Gateway | Internet access |
| Route Table | Controls traffic |
| Security Group | Firewall |
| EC2 | Virtual server |
| Elastic IP | Static public IP |

---

# Terraform Commands

Initialize Terraform:

```bash
terraform init
```

Validate configuration:

```bash
terraform validate
```

Check execution plan:

```bash
terraform plan
```

Create infrastructure:

```bash
terraform apply
```

Display infrastructure details:

```bash
terraform show
```

Destroy infrastructure:

```bash
terraform destroy
```

Unlock Terraform state:

```bash
terraform force-unlock LOCK_ID
```

---

# Multiple EC2 using count

Example:

```hcl
resource "aws_instance" "myserver" {

count=2

ami=data.aws_ami.ubuntu.id

instance_type=var.instance_type

subnet_id=aws_subnet.public.id

vpc_security_group_ids=[aws_security_group.web_sg.id]

tags={
Name="production-server-${count.index}"
}

}
```

Terraform creates:

```text
production-server-0
production-server-1
```

---

# Outputs Example

```bash
instance_ids = [
"i-xxxxxxxx",
"i-yyyyyyyy"
]

instance_public_ips = [
"18.xxx.xxx.xxx",
"100.xxx.xxx.xxx"
]

vpc_id = "vpc-xxxxxxxx"
```

---

# Learning Outcomes

After completing this project:

- Learned Terraform workflow
- Created AWS infrastructure
- Understood Terraform state
- Worked with multiple EC2 instances
- Learned Elastic IP
- Understood subnet and VPC concepts
- Learned infrastructure scaling

---

# Author

Ramjeet Prajapati

DevOps Engineer
