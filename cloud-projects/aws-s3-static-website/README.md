# AWS S3 Static Website Hosting

A beginner-friendly cloud project that demonstrates how to host a static website using **Amazon Simple Storage Service (Amazon S3)** and the AWS CLI.

## What this project demonstrates

- Creating and using an S3 bucket for static website files.
- Enabling static website hosting with an index document and an error document.
- Uploading HTML, CSS, and other static assets with the AWS CLI.
- Understanding bucket policies and the difference between private object storage and public website content.
- Repeating deployment steps through a shell script.

## Project structure

- `index.html` — sample responsive cloud-project landing page.
- `deploy.sh` — uploads the website and configures the website documents for an existing bucket.

## Prerequisites

1. An AWS account and an S3 bucket name that is globally unique.
2. AWS CLI installed and configured with an IAM identity that has the required S3 permissions.
3. A bucket in the AWS Region you intend to use.

## Deployment

Set your bucket and region, then run:

```bash
export BUCKET_NAME="replace-with-your-unique-bucket-name"
export AWS_REGION="ap-south-1"
chmod +x deploy.sh
./deploy.sh
```

The script uploads the site and sets `index.html` and `error.html` as the website documents. Before making a website public, review S3 Block Public Access settings and apply only the minimum bucket policy required for public read access to website objects. Do not store private files or credentials in this bucket.

Enable **Static website hosting** in the bucket's Properties if it is not already enabled. Then use the website endpoint shown by the S3 console to test the page. The S3 website endpoint does not itself provide HTTPS; for a production HTTPS website, consider CloudFront with an appropriate origin and access configuration.

## Learning outcomes

This project provides hands-on practice with object storage, cloud hosting concepts, IAM permissions, bucket configuration, command-line deployment, and basic cloud security awareness.

## Important note

This repository contains the sample website and deployment instructions. A live AWS deployment is not included; it must be completed in an AWS account.

## Official documentation

- [Host a static website using Amazon S3](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html)
- [Enable website hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/EnableWebsiteHosting.html)
