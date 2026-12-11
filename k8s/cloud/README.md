# Cloud Kubernetes Preparation

These files prepare the project for a managed Kubernetes cluster. They do not create a cloud account, cluster, load balancer, DNS record, or paid resource.

## Before deployment

1. Obtain a Kubernetes provider kubeconfig and confirm `kubectl` context.
2. Confirm a default dynamic StorageClass exists.
3. Replace the example domain values.
4. Create real secret values outside Git and apply them using `kubectl` or the provider secret workflow.
5. Install Traefik or the provider ingress controller.
6. Install cert-manager and the ClusterIssuer only after DNS is live.

## Storage differences

The existing PVC manifests use `standard` and `RWO`. Each provider must supply a compatible dynamic StorageClass. Do not delete or repoint existing PVCs.

## Deployment order

- Apply Secrets and existing database manifests
- Apply MySQL PVC and deployment
- Apply Crater PVC and deployment
- Apply Nginx, Adminer, and Ingress manifests
- Create DNS records pointing to the ingress LoadBalancer IP
- Install cert-manager and apply HTTPS configuration
