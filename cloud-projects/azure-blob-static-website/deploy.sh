#!/usr/bin/env bash
set -euo pipefail

: "${AZURE_RESOURCE_GROUP:?Set AZURE_RESOURCE_GROUP}"
: "${AZURE_STORAGE_ACCOUNT:?Set AZURE_STORAGE_ACCOUNT to a globally unique lowercase name}"
AZURE_LOCATION="${AZURE_LOCATION:-centralindia}"

echo "Checking Azure CLI login..."
az account show >/dev/null

echo "Creating resource group..."
az group create --name "$AZURE_RESOURCE_GROUP" --location "$AZURE_LOCATION" >/dev/null

echo "Creating Storage account..."
az storage account create \
  --name "$AZURE_STORAGE_ACCOUNT" \
  --resource-group "$AZURE_RESOURCE_GROUP" \
  --location "$AZURE_LOCATION" \
  --sku Standard_LRS \
  --kind StorageV2 \
  --allow-blob-public-access true >/dev/null

echo "Enabling static website hosting..."
az storage blob service-properties update \
  --account-name "$AZURE_STORAGE_ACCOUNT" \
  --static-website \
  --index-document index.html \
  --404-document 404.html >/dev/null

echo "Uploading HTML website files to the $web container..."
az storage blob upload-batch \
  --account-name "$AZURE_STORAGE_ACCOUNT" \
  --destination '$web' \
  --source . \
  --auth-mode login \
  --pattern '*.html'

echo "Deployment complete. Find the primary endpoint in Storage account > Static website."
echo "Review permissions and delete the resource group when the learning project is no longer needed."
