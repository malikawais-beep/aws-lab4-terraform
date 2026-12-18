# AWS Lab 4 – Infrastructure Deployment Using Terraform

## Project Overview

This project demonstrates the deployment and management of AWS infrastructure using Terraform.

The infrastructure was deployed in the AWS Sydney region (`ap-southeast-2`). The project covers storage, networking, IAM permissions, content delivery, shared file storage, and automated backups.

**Repository:** https://github.com/malikawais-beep/aws-lab4-terraform

## AWS Services Used

- **Amazon S3:** Object storage for application assets and uploads.
- **Amazon CloudFront:** Content delivery for S3-hosted assets.
- **Amazon EFS:** Shared and encrypted file storage.
- **Amazon EC2:** Application instances in separate subnets.
- **AWS IAM:** Roles and permissions for application and backup access.
- **AWS Backup:** Scheduled backups with a seven-day retention period.
- **Amazon VPC:** Existing networking infrastructure, including subnets and route tables.
- **Amazon NAT Gateway:** Outbound internet access for private subnets.

## Project Structure

| File or folder | Purpose |
|---|---|
| `main.tf` | AWS provider configuration and S3 bucket |
| `networking.tf` | NAT Gateway and private route tables |
| `efs.tf` | EFS filesystem, mount targets, EC2 instances and security-group tags |
| `iam.tf` | IAM policy for presigned S3 uploads |
| `cloudfront.tf` | CloudFront distribution and origin access control |
| `backup.tf` | Backup vault, IAM role, backup plan and selection |
| `lifecycle.tf` | S3 lifecycle rules |
| `.terraform.lock.hcl` | Locked Terraform provider versions |
| `.gitignore` | Files excluded from Git |
| `web-build/` | Static website build files |

## Infrastructure Details

### 1. Amazon S3

An S3 bucket was configured for application assets and uploads.

Security and storage configurations included:

- Public access blocked.
- Bucket versioning enabled.
- Server-side encryption using AES-256.
- Lifecycle transitions for objects under the `uploads/` prefix.

### 2. CloudFront

A CloudFront distribution was configured with the S3 bucket as its origin.

An Origin Access Control (OAC) was used to allow CloudFront to access private S3 objects securely.

The distribution used HTTPS redirection and allowed GET and HEAD requests.

### 3. Amazon EFS

An encrypted EFS filesystem was created for shared application storage.

Two mount targets were configured in separate Availability Zones to provide access from both application subnets.

### 4. Amazon EC2

Two EC2 application instances were configured in separate subnets.

The instances used an existing IAM instance profile and were associated with the relevant security groups.

### 5. IAM

An IAM inline policy was configured for presigned uploads to the S3 `uploads/` prefix.

The policy restricted access to the required S3 operation and required secure transport.

A separate IAM role was created for AWS Backup with the required backup and restore permissions.

### 6. AWS Backup

A backup vault and daily backup plan were configured.

The backup selection used the tag:

- Key: `Backup`
- Value: `daily`

The backup lifecycle was configured for seven-day retention.

### 7. Networking

The project used existing VPC networking infrastructure.

A NAT Gateway was configured in an existing public subnet, and default routes were configured for two existing private route tables.

The project also managed tags on an existing EFS security group.

## Existing Resources and Terraform Import

Some AWS infrastructure already existed before this project. Instead of creating duplicate route entries, the existing private route entries were imported into Terraform state.

The following commands were used:

**Private route A**

```bash
terraform import aws_route.private_a_nat 'rtb-0a55454d1c64e8fa9_0.0.0.0/0'
```

**Private route B**

```bash
terraform import aws_route.private_b_nat 'rtb-0ce432ab798d90d98_0.0.0.0/0'
```

The EFS security group was also an existing resource. Terraform managed individual tags on that security group rather than creating a replacement security group.

**Important:** `terraform import` connects an existing AWS resource to Terraform state. It does not automatically generate the resource configuration in a `.tf` file. Both the configuration and the import operation are required.

## Prerequisites

Before deploying this project, ensure you have:

- An AWS account with the required permissions.
- AWS CLI installed and configured.
- Terraform installed.
- Access to the required existing VPC, subnets and security groups.
- The required existing IAM instance profile.
- An allocated Elastic IP for the NAT Gateway.

## Deployment Instructions

Run these commands from the project directory.

### 1. Initialize Terraform

```bash
terraform init
```

### 2. Validate the configuration

```bash
terraform validate
```

### 3. Review the deployment plan

```bash
terraform plan
```

### 4. Deploy the infrastructure

```bash
terraform apply
```

Review the plan before confirming the deployment.

## Verification

Useful commands for checking Terraform-managed resources:

```bash
terraform state list
```

```bash
terraform show
```

AWS resources can also be checked through the AWS Management Console or AWS CLI.

## Cleanup

To remove resources managed by Terraform, review the destruction plan before confirming:

```bash
terraform plan -destroy
```

```bash
terraform destroy
```

**Warning:** This project references existing shared networking resources. A full Terraform destroy can remove resources that other labs depend on if they are managed in the same state. Review the destruction plan carefully before proceeding.

## Project Cleanup Status

After completing the Lab 4 deployment and verification, the Lab 4 AWS resources were removed as part of account cleanup.

The following were removed:

- Lab 4 EC2 instances.
- EFS filesystem and mount targets.
- CloudFront distribution and Origin Access Control.
- S3 bucket and stored object versions.
- AWS Backup vault, plan, selection and recovery points.
- Lab 4 IAM backup role and attached policies.
- Lab 4 security-group tags.
- NAT Gateway and associated private default routes.

The shared VPC, existing security group, shared IAM roles and other resources belonging to previous labs were preserved.

The Terraform source files in this repository document the infrastructure configuration used for the Lab 4 deployment. The repository is therefore a record of the completed deployment, not a confirmation that the AWS resources are currently running.

## Security Notes

- Never commit AWS access keys or secret credentials.
- Do not commit Terraform state files.
- Do not commit the `.terraform/` directory.
- Review `.gitignore` before pushing changes.
- Use IAM permissions with the minimum access required.

## Conclusion

This project provided practical experience with AWS infrastructure provisioning, Terraform resource management, importing existing resources, IAM permissions, storage security, networking, content delivery and backup configuration.
