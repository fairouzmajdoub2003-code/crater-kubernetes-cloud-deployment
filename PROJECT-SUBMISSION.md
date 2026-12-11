# DevOps Final Exam Submission Guide

## Application

Crater is deployed as a PHP-FPM application behind Nginx on Kubernetes. MySQL stores application data on a persistent volume. Adminer provides database administration.

## Local Kubernetes Resources

- Crater: PHP-FPM on port 9000
- Nginx: LoadBalancer on port 8081
- MySQL: ClusterIP on port 3306 with an existing PVC
- Adminer: LoadBalancer on port 8082
- Traefik: ingress LoadBalancer on ports 80 and 443
- Portainer: LoadBalancer on port 9000 with persistent storage

## Safe Demonstration Commands

```powershell
kubectl get pods -A
kubectl get deployments -A
kubectl get services -A
kubectl get pvc -A
kubectl get ingress -A
kubectl rollout status deployment/crater
kubectl rollout status deployment/adminer
kubectl rollout status deployment/traefik -n traefik
kubectl rollout status deployment/portainer -n portainer
kubectl exec deployment/crater -- php artisan migrate:status
```

## HTTP Endpoints

- Crater: `http://localhost:8081`
- Adminer: `http://localhost:8082`
- Portainer: `http://localhost:9000`

Local Ingress hostnames:

- `crater.local`
- `adminer.local`
- `portainer.local`

## Persistence Demonstration

Show the MySQL PVC and Crater storage PVC with `kubectl get pvc -A`. Restart Crater with `kubectl rollout restart deployment/crater` and confirm migrations and runtime directories remain available.

## Security and Data Handling

- Database passwords remain in Kubernetes Secrets.
- Secret values must not be committed to Git or printed in documentation.
- Existing MySQL data and PVCs were not deleted or reset.
- Cloud provisioning and paid resources are not performed in this repository.

## Pending User Input

The Crater browser installer still requires the existing database password. Complete that form before claiming administrator login, customer, or invoice workflows.

## Cloud and Domain Preparation

The `k8s/cloud` directory contains a staged HTTPS issuer, example domain Ingress, and deployment guidance. Replace example domain values and owner email before applying in a cloud cluster.
