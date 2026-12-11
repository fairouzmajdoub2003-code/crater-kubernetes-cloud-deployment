# Crater Kubernetes Cloud Deployment

## Project Overview

This is my DevOps final project. The goal is to deploy Crater, an open-source invoicing application, on a cloud-based Kubernetes cluster.

I am using Docker to build my own application image and Kubernetes to manage the application and its supporting services.

## Technologies Used

- Docker and Docker Compose
- Kubernetes and kubectl
- PHP 8.1 and Laravel (Crater)
- MySQL 8.0
- Nginx
- Git and GitHub
- Docker Hub

## Local Docker Setup

I built a custom Docker image from the Crater source code and tested the application locally using Docker.

The local environment includes:

- **Crater:** Laravel application running in a PHP-FPM container
- **Nginx:** Web server accessible through port 8080
- **MySQL:** Database running in a separate Docker container
- **Docker network:** `crater-network`
- **Persistent MySQL volume:** `crater-mysql-data`

The application is accessible locally at:

`http://localhost:8080`

I completed the Crater installation, created an administrator account, configured the company information, and successfully accessed the dashboard.

## Database Configuration

I configured MySQL 8.0 using Docker.

- Container: `crater-mysql`
- Application database: `crater_fresh`
- Persistent volume: `crater-mysql-data`

I verified the database connection and confirmed that the application tables, administrator account, and company information were saved successfully.

Database credentials are stored in a local `.env` file, which is excluded from GitHub.

## Custom Docker Image

I built my own Docker image from the assigned Crater source code instead of using a prebuilt Crater application image.

The image was successfully uploaded to my personal Docker Hub account.

**Docker Hub repository:**

https://hub.docker.com/r/fayrouz123mejdoub/crater-custom

**Image:**

`fayrouz123mejdoub/crater-custom:v3`

To download the image:

```bash
docker pull fayrouz123mejdoub/crater-custom:v3
```

## Completed Work

- Installed and configured Docker, Git, and kubectl
- Built a custom Crater Docker image
- Configured Nginx and PHP-FPM
- Created a MySQL database with persistent Docker storage
- Completed the local Crater installation
- Tested the application dashboard
- Uploaded the custom image to Docker Hub
- Published the project configuration on GitHub

## Local Kubernetes Access

- Crater direct service: `http://localhost:8081`
- Adminer direct service: `http://localhost:8082`
- Portainer direct service: `http://localhost:9000`
- Traefik local port-forward test: `http://127.0.0.1:18082`

Local host routes are prepared for:

- `crater.local`
- `adminer.local`
- `portainer.local`

## Local Kubernetes Components

- Crater PHP-FPM with persistent `storage` and `bootstrap/cache` volumes
- MySQL 8.0 with persistent storage
- Nginx serving the Crater public directory
- Adminer database management page
- Traefik ingress controller with Kubernetes RBAC and Ingress routes
- Portainer CE with persistent data storage
- Kubernetes Secrets kept out of documentation and Git

## Installation Status

The Crater database schema and migrations are present. The administrator login, customer, and invoice workflows are not yet verified because the browser installation password step is pending.

The installer must use the existing `MYSQL_PASSWORD` value. Do not change or commit that Secret.

## Cloud Deployment Preparation

The [cloud preparation manifest](k8s/cloud/README.md) and [DNS/HTTPS guide](k8s/cloud/DOMAIN-DNS.md) prepare for managed Kubernetes deployment. These files do not create a cluster or paid resources.

Before cloud deployment:

- Complete Crater installation locally
- Obtain and approve a custom domain
- Create a managed Kubernetes cluster
- Create provider-compatible Secrets and StorageClasses
- Configure DNS for the ingress LoadBalancer
- Install cert-manager and verify staging HTTPS

## Project Status

**Local Docker deployment: Completed**

**Docker Hub image: Published**

**Local Kubernetes core deployment: Completed**

**Adminer: Verified on port 8082**

**Traefik: Installed and routed locally**

**Portainer: Installed and direct endpoint verified**

**Cloud preparation: Prepared, not provisioned**

**Crater login and invoice verification: Pending installer password**

DevOps Final Project — December 2026
