# Crater Kubernetes Cloud Deployment

## Project Overview
This project focuses on deploying the open-source
Crater invoicing application to a cloud-based
Kubernetes cluster.

The deployment will use Docker, Kubernetes,
MySQL/MariaDB, Traefik, Adminer, and Portainer.

Original application:
https://github.com/crater-invoice-inc/crater

## Environment Setup
- Operating System: Windows
- Docker Desktop: 4.98.0
- Docker Engine: 29.9.2
- Container platform: Linux/AMD64

## Project Progress
- [x] Docker Desktop installed and running
- [x] Docker Engine verified using `docker version`
- [x] GitHub repository created
- [ ] Clone Crater source code
- [ ] Build custom Docker image
- [ ] Push image to Docker Hub
- [ ] Deploy Kubernetes cluster
- [ ] Configure database and persistent storage
- [ ] Configure Traefik ingress and domain
- [ ] Deploy Adminer and Portainer
- [ ] Test the complete deployment

## Current Status
Project setup in progress — December 2026.
- Git: 2.55.0.windows.2
- Visual Studio Code: Installed and verified
- ## Local Development Setup
- ## Local MySQL Database Setup

For local testing, I created a MySQL 8.0 database using Docker.

- Docker network: crater-network
- MySQL container: crater-mysql
- Database: crater
- Persistent Docker volume: crater-mysql-data

I verified the database by connecting to the MySQL
container and running SHOW DATABASES;.

The database will be used to test the Crater application
before deploying it to Kubernetes.

- Installed and verified Docker Desktop, Git, and Visual Studio Code.
- Cloned the original Crater application repository.
- Cloned the personal Kubernetes deployment repository.
- Inspected Crater's existing Dockerfile.
- Identified PHP 8.1, Composer, and MySQL-related PHP extensions.

**Current status:** Local environment ready. Custom Docker image build is the next task.
