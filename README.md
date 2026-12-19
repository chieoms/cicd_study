# CI/CD Study Project

A hands-on CI/CD project that provisions an AWS EC2 instance with Terraform, configures Docker with Ansible over AWS Systems Manager Session Manager (SSM), and deploys a containerized nginx application through GitHub Actions.

## Architecture

```text
GitHub Actions
    |
    | OIDC assumes AWS deployment role
    v
Docker Hub <-- builds nginx image
    |
    | SSM SendCommand
    v
Private EC2 instance
    |
    +-- Docker Engine
    +-- demo_cicd container on port 80
    |
Internal Application Load Balancer (HTTP)
    |
CloudFront distribution with VPC origin
```

The infrastructure is designed around passwordless, SSH-independent automation:

- Terraform creates the VPC, public and private subnets, NAT gateway, EC2 instance, security groups, IAM instance profile, internal ALB, CloudFront distribution, and GitHub OIDC role.
- The EC2 instance is placed in a private subnet and receives the SSM managed policy, so it can be managed through AWS Systems Manager without SSH access or a public IP.
- Ansible generates an inventory entry using the EC2 instance ID and connects through `amazon.aws.aws_ssm`.
- GitHub Actions builds and pushes the application image, then deploys it to EC2 with `aws ssm send-command`.
- CloudFront connects to the private ALB through a VPC origin.

## Repository Structure

```text
.
├── app/
│   ├── Dockerfile              # Builds the nginx application image
│   └── index.html              # Static application content
├── aws/
│   ├── main.tf                 # Root Terraform module composition
│   ├── provider.tf             # AWS provider configuration
│   ├── variables.tf            # Root input variables
│   ├── output.tf               # Root Terraform outputs
│   ├── terraform.tfvars        # Terraform variable values
│   └── modules/
│       ├── vpc/                # VPC, subnets, routes, NAT, and internet gateway
│       ├── server/             # Private EC2 instance and key pair
│       ├── security_group/     # EC2 and internal ALB security groups
│       ├── server_iam_role/    # EC2 SSM instance profile
│       ├── github_iam_role/    # GitHub OIDC deployment role
│       ├── internal_alb/       # Internal Application Load Balancer
│       └── cloudfront/         # CloudFront distribution and VPC origin
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/              # Generated EC2 SSM inventory
│   ├── playbooks/
│   │   └── ec2_setup.yml       # Installs Docker and Docker Compose
│   └── roles/docker/
├── python/main_modules.py      # Terraform, SSH key, and Ansible helpers
├── create.py                   # End-to-end infrastructure and setup workflow
├── destroy.py                  # Terraform destruction and local cleanup
├── config.json                 # AWS region and existing SSM S3 bucket
└── .github/workflows/main.yml   # Build and deploy workflow
```

## Prerequisites

Install and configure the following tools:

- Python 3
- Terraform 1.x
- Ansible
- AWS CLI configured with credentials that can create VPC, EC2, IAM, ALB, CloudFront, and related resources
- `session-manager-plugin` for AWS CLI SSM access
- Docker and Docker Compose (optional for local testing)
- Ansible AWS collections required by the SSM connection plugin

Required Ansible collections:

```bash
ansible-galaxy collection install amazon.aws
```

An existing S3 bucket is required for Ansible SSM file transfer when configured by `config.json`.

## Configuration

### AWS region and S3 bucket

Update `config.json` before provisioning:

```json
{
  "existing_s3_bucket_name": "your-existing-ansible-ssm-bucket",
  "aws_region": "us-east-1"
}
```

The bucket must be accessible to the EC2 instance role and the account running Ansible.

### Terraform variables

Update `aws/terraform.tfvars` for your AWS account and GitHub repository:

- `github_username`: GitHub username or organization name.
- `github_repo`: Repository name.
- `github_owner_id`: Numeric GitHub owner ID.
- `github_repo_id`: Numeric GitHub repository ID.
- `tags`: Resource tags.

The default EC2 configuration uses:

- Ubuntu AMI: `ami-0bea84de378110048`
- Instance type: `t2.medium`
- Root volume: 15 GB GP3
- Private subnet placement
- HTTP access to port 80 through the internal ALB and CloudFront

Review these values before applying them to ensure they match your account region and requirements.

## Provision and Configure

From the project root, run:

```bash
python3 create.py
```

This workflow:

1. Creates or reuses `aws/.ssh_keys/server_key`.
2. Initializes Terraform.
3. Applies the Terraform configuration.
4. Writes Terraform outputs to `aws/server_outputs.json`.
5. Generates `ansible/inventory/aws_ec2.ini` for the EC2 instance.
6. Runs the EC2 Docker setup playbook through Ansible and SSM.

Terraform output includes:

- `instance_id`
- `aws_role_arn`
- `cloudfront_domain_name`

## Destroy Infrastructure

From the project root, run:

```bash
python3 destroy.py
```

The script destroys the Terraform-managed infrastructure and removes local SSH keys and Terraform output files.

> **Security:** The repository ignores generated Terraform state, private SSH keys, Terraform output, and generated inventory files. Keep AWS credentials and secrets outside the repository and restrict access to Terraform state, which can contain sensitive infrastructure information.

## GitHub Actions Deployment

The workflow at `.github/workflows/main.yml` runs on pushes to the `3_private_ec2` branch.

It performs these steps:

1. Checks out the repository.
2. Logs in to Docker Hub.
3. Builds `app/Dockerfile` with Buildx.
4. Pushes the image with SHA and `latest` tags.
5. Uses GitHub OIDC to assume the Terraform-created AWS deployment role.
6. Sends a shell command through AWS SSM to pull and replace the running container.

### Required GitHub secrets

Configure these repository secrets:

| Secret | Purpose |
|---|---|
| `DOCKERHUB_USERNAME` | Docker Hub namespace used by the image tag |
| `DOCKERHUB_TOKEN` | Docker Hub access token |
| `IAM_ROLE_ARN` | ARN of the GitHub Actions deployment IAM role |
| `INSTANCE_ID` | EC2 instance ID to receive the deployment command |

The `IAM_ROLE_ARN` and `INSTANCE_ID` values are available as Terraform outputs after provisioning. Check `aws/server_outputs.json` after `create.py` finishes.


