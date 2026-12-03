## Current Status

Project setup in progress — December 2026.

- Git: 2.55.0.windows.2
- Visual Studio Code: Installed and verified

## Local Development Setup

The Crater application is being prepared for local testing with Docker before deployment to Kubernetes.

## Local MySQL Database Setup

I configured MySQL 8.0 using Docker for local testing.

- Docker network: `crater-network`
- MySQL container: `crater-mysql`
- Database name: `crater`
- Persistent volume: `crater-mysql-data`

I successfully connected to MySQL and verified that the `crater` database exists using `SHOW DATABASES;`.

The next step is to connect the Crater application to MySQL and test it locally before deploying it to Kubernetes.