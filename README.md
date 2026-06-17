########## This document provides details of what this ##########
########## application is all about and how to successfully #########
########## run it using terraform ###################################

# Serverless User Registration API

A fully serverless user registration application built on AWS. This project demonstrates a complete serverless architecture using API Gateway, Lambda, DynamoDB, S3, and CloudFront, all provisioned as infrastructure as code with Terraform.

## Table of Contents

- [Overview](#overview)
- [Architecture](#architecture)
- [Features](#features)
- [Prerequisites](#prerequisites)
- [Project Structure](#project-structure)
- [Deployment Instructions](#deployment-instructions)
  - [1. Clone the Repository](#1-clone-the-repository)
  - [2. Configure AWS Credentials](#2-configure-aws-credentials)
  - [3. Customize Variables](#3-customize-variables)
  - [4. Deploy with Terraform](#4-deploy-with-terraform)
  - [5. Access the Application](#5-access-the-application)
- [API Endpoints](#api-endpoints)
- [Testing the Application](#testing-the-application)
- [Clean Up](#clean-up)
- [Troubleshooting](#troubleshooting)
- [Cost Considerations](#cost-considerations)

## Overview

This application provides a complete user registration system where users can be created, viewed, updated, and deleted. All components are serverless, meaning there are no servers to manage, and you only pay for what you use.

## Architecture

The application consists of the following AWS services:
┌─────────────────────────────────────────────────────────────────┐
│ CloudFront (CDN) │
│ https://api.handart.site │
└─────────────────────────────────────────────────────────────────┘
│
▼
┌─────────────────────────────────────────────────────────────────┐
│ S3 Bucket │
│ (Static Website Hosting) │
│ - index.html, style.css, index.js │
└─────────────────────────────────────────────────────────────────┘
│
▼
┌─────────────────────────────────────────────────────────────────┐
│ API Gateway │
│ (REST API - application-api) │
│ Stage: /register │
└─────────────────────────────────────────────────────────────────┘
│
▼
┌─────────────────────────────────────────────────────────────────┐
│ Lambda Function │
│ (serverless-lambda) │
│ Python 3.12 Runtime (60s, 512MB) │
└─────────────────────────────────────────────────────────────────┘
│
▼
┌─────────────────────────────────────────────────────────────────┐
│ DynamoDB Table │
│ (userserverless) │
│ Partition Key: id │
└─────────────────────────────────────────────────────────────────┘

text

### Service Breakdown

| Service | Purpose |
|---------|---------|
| **DynamoDB** | Stores user data (id, name, email, created_at) |
| **Lambda** | CRUD operations for user management |
| **API Gateway** | REST API endpoints for frontend communication |
| **S3** | Hosts static frontend files (HTML, CSS, JS) |
| **CloudFront** | CDN for faster global content delivery |
| **Route53** | Custom domain name (api.handart.site) |
| **ACM** | SSL/TLS certificate for HTTPS |

## Features

- ✅ **Create users** - Add new users with name and email
- ✅ **Read users** - View all users or a specific user by ID
- ✅ **Update users** - Modify user information
- ✅ **Delete users** - Remove users from the system
- ✅ **CORS enabled** - Allows cross-origin requests from any domain
- ✅ **SSL/TLS** - HTTPS via AWS Certificate Manager
- ✅ **Custom domain** - Route53 integration (api.handart.site)
- ✅ **CI/CD ready** - Fully automated Terraform deployment
- ✅ **Cost optimized** - Serverless, pay-per-use model

## Prerequisites

Before deploying, ensure you have the following installed and configured:

### Required Tools

- **Terraform** (v1.5 or later) - [Download](https://www.terraform.io/downloads)
- **AWS CLI** (v2.0 or later) - [Download](https://aws.amazon.com/cli/)
- **AWS Account** with appropriate permissions

### AWS CLI Configuration

```bash
aws configure
You will be prompted for:

AWS Access Key ID

AWS Secret Access Key

Default region (e.g., us-east-1)

Verify Your Setup
bash
# Check AWS credentials
aws sts get-caller-identity

# Check Terraform version
terraform version
Project Structure
text
serverless-user-api/
├── main.tf                 # Main Terraform configuration
├── variables.tf            # Input variables
├── outputs.tf              # Output values
├── rout53.tf               # Route53, ACM certificate, and DNS records
├── lambda/                 # Lambda function code
│   ├── lambda_function.py  # Python CRUD logic
│   └── custom_encoder.py   # JSON encoder for Decimal handling
├── frontend/               # Static website files
│   ├── index.html          # Main HTML page
│   ├── index.js            # JavaScript for API calls
│   └── style.css           # Custom styles
└── terraform.tfvars        # Environment-specific variables
Deployment Instructions
1. Clone the Repository
bash
git clone https://github.com/your-username/serverless-user-api.git
cd serverless-user-api
2. Configure AWS Credentials
bash
aws configure
# Or set environment variables:
export AWS_ACCESS_KEY_ID=your_access_key
export AWS_SECRET_ACCESS_KEY=your_secret_key
export AWS_DEFAULT_REGION=us-east-1
3. Customize Variables
Create a terraform.tfvars file with your custom values:

hcl
aws_region      = "us-east-1"
environment     = "dev"
s3_bucket_name  = "your-unique-bucket-name-2024"  # Must be globally unique
4. Deploy with Terraform
bash
# Initialize Terraform
terraform init

# Review the deployment plan
terraform plan

# Deploy the infrastructure
terraform apply

# Confirm by typing "yes" when prompted
5. Access the Application
After successful deployment, Terraform will output the URLs:

bash
# Get all outputs
terraform output

# Get specific outputs
terraform output api_gateway_url
terraform output cloudfront_domain_name
terraform output route53_record_url
Output	Description
api_gateway_url	API Gateway endpoint for backend calls
cloudfront_domain_name	CloudFront distribution URL (e.g., d123.cloudfront.net)
route53_record_url	Custom domain URL (e.g., https://api.handart.site)
s3_bucket_name	S3 bucket name for static hosting
dynamodb_table_name	DynamoDB table name
Access your application:

text
https://api.handart.site
API Endpoints
Method	Endpoint	Description
GET	/health	Health check endpoint
GET	/users	Get all users
POST	/user	Create a new user
GET	/user?id=USER_ID	Get a specific user
PUT	/user?id=USER_ID	Update a user
DELETE	/user?id=USER_ID	Delete a user
Example API Calls
Create a user:

bash
curl -X POST https://api.handart.site/register/user \
  -H "Content-Type: application/json" \
  -d '{"name":"John Doe","email":"john@example.com"}'
Get all users:

bash
curl -X GET https://api.handart.site/register/users
Get a specific user:

bash
curl -X GET "https://api.handart.site/register/user?id=USER_ID"
Testing the Application
1. Frontend Testing
Navigate to https://api.handart.site

Click the Create User button

Fill in the name and email fields

Click OK to create the user

Verify the user appears in the table

2. Backend Testing
bash
# Check health endpoint
curl -X GET https://api.handart.site/register/health

# Create a user
curl -X POST https://api.handart.site/register/user \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com"}'

# Get all users
curl -X GET https://api.handart.site/register/users
3. Verify in DynamoDB
bash
# Scan the DynamoDB table
aws dynamodb scan --table-name userserverless --region us-east-1 --output table
Clean Up
To avoid incurring charges, destroy the infrastructure when not in use:

bash
terraform destroy
Important: CloudFront distributions take time to be removed from edge locations. The destroy process may take 5-15 minutes.

Troubleshooting
403 Error - Access Denied
Issue: CloudFront returns 403 errors.

Solution: Ensure the S3 bucket policy allows CloudFront access:

bash
aws s3api get-bucket-policy --bucket YOUR_BUCKET_NAME --region us-east-1
SSL Certificate Issues
Issue: Custom domain returns SSL certificate errors.

Solution:

Verify the certificate is validated in us-east-1:

bash
aws acm list-certificates --region us-east-1
Check certificate validation status:

bash
aws acm describe-certificate --certificate-arn CERT_ARN --region us-east-1
API Gateway 500 Errors
Issue: Lambda returns 500 errors.

Solution: Check CloudWatch Logs:

bash
aws logs describe-log-groups --log-group-name-prefix /aws/lambda/serverless-lambda
Duplicate S3 Bucket Name
Issue: Error: BucketAlreadyExists

Solution: Change the s3_bucket_name in terraform.tfvars to a globally unique name.

Missing "Create User" Button
Issue: The button doesn't appear in the UI.

Solution: Update index.html to remove d-none d-lg-block classes from the button container.

CloudFront Deployment Takes Too Long
Issue: CloudFront distribution status shows "In Progress" for a long time.

Solution: CloudFront deployments typically take 5-15 minutes. Be patient and check status:

bash
aws cloudfront get-distribution --id YOUR_DISTRIBUTION_ID
Cost Considerations
Service	Pricing Model	Monthly Estimate
Lambda	Pay per invocation	Free tier: 1M requests/month
API Gateway	Pay per request	Free tier: 1M requests/month
DynamoDB	Pay per request	Free tier: 25GB
S3	Storage + Requests	~$0.50/month (small site)
CloudFront	Data transfer	~$1.00/month (light traffic)
Route53	Per hosted zone	$0.50/month
ACM	Free	$0.00/month
Estimated total for development/testing: $2-5/month

License
This project is for educational purposes only.

Acknowledgments
Built with Terraform

Powered by AWS

Frontend uses Bootstrap and SweetAlert2