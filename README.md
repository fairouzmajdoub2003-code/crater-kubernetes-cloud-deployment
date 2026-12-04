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

## Next Steps

The next stage is deploying the application to a cloud Kubernetes cluster.

Planned tasks include:

- Provisioning a cloud Kubernetes cluster
- Deploying the custom Crater image
- Configuring MySQL with Kubernetes persistent storage
- Deploying Adminer for database management
- Configuring Traefik for ingress routing
- Deploying Portainer for monitoring
- Connecting a custom domain
- Testing the complete cloud deployment

## Project Status

**Local Docker deployment: Completed**

**Docker Hub image: Published**

**Cloud Kubernetes deployment: In progress**

DevOps Final Project — December 2026
