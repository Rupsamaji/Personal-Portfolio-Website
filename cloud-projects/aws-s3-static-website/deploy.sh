#!/usr/bin/env bash
set -euo pipefail

: "${BUCKET_NAME:?Set BUCKET_NAME to your existing globally unique S3 bucket name}"
AWS_REGION="${AWS_REGION:-ap-south-1}"

echo "Checking AWS CLI identity..."
aws sts get-caller-identity >/dev/null

echo "Enabling static website hosting..."
aws s3 website "s3://${BUCKET_NAME}" --index-document index.html --error-document error.html --region "${AWS_REGION}"

echo "Uploading website files..."
aws s3 sync . "s3://${BUCKET_NAME}" \
  --exclude "README.md" \
  --exclude "deploy.sh" \
  --exclude ".git/*" \
  --region "${AWS_REGION}"

echo "Upload complete. Check the S3 bucket Properties > Static website hosting for its endpoint."
echo "Review Block Public Access and bucket-policy settings before enabling public website access."
