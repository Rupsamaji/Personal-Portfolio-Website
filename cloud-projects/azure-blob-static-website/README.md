# Microsoft Azure Blob Storage Static Website

A beginner-friendly cloud project that demonstrates how to host a static website using **Azure Storage static website hosting** and the Azure CLI.

## What this project demonstrates

- Creating an Azure resource group and Storage account.
- Enabling the Static website feature on a Storage account.
- Uploading website files to the special `$web` container.
- Configuring index and 404 error documents.
- Using Azure CLI to automate a repeatable deployment.

## Project structure

- `index.html` — sample responsive cloud-project landing page.
- `deploy.sh` — creates the required Azure resources and uploads the website.

## Prerequisites

1. An Azure subscription.
2. Azure CLI installed.
3. Permission to create resource groups and Storage accounts in the selected subscription.
4. A globally unique lowercase Storage account name containing 3–24 letters or numbers.

## Deployment

Sign in to Azure, set the required environment variables, and run:

```bash
az login
export AZURE_RESOURCE_GROUP="cloud-static-site-rg"
export AZURE_LOCATION="centralindia"
export AZURE_STORAGE_ACCOUNT="replacewithuniqueaccountname"
chmod +x deploy.sh
./deploy.sh
```

The script creates the resource group and Storage account if needed, enables static website hosting, and uploads the sample page to the `$web` container. After deployment, retrieve the primary endpoint from the Storage account's **Static website** page in the Azure portal.

## Learning outcomes

This project provides practical exposure to cloud resource provisioning, object storage, static website hosting, Azure CLI commands, resource groups, and basic cloud deployment workflows.

## Security and cost note

Static website files are publicly readable through the website endpoint. Do not upload confidential information, credentials, or personal data. Azure resources may incur charges; review pricing and delete the resource group when finished if you no longer need it.

## Important note

This repository contains the sample website and deployment instructions. A live Azure deployment is not included; it must be completed in an Azure subscription.

## Official documentation

- [Static website hosting in Azure Storage](https://learn.microsoft.com/en-us/azure/storage/blobs/storage-blob-static-website)
- [Host a static website in Azure Storage](https://learn.microsoft.com/en-us/azure/storage/blobs/storage-blob-static-website-how-to)
