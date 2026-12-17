# Crater Kubernetes Cloud Deployment

This is my DevOps final project. I built a custom Docker image for Crater, an open-source invoicing app, and deployed it on a single-node K3s cluster on Microsoft Azure.

## Live demo

| Service | URL | What to show |
| --- | --- | --- |
| Crater | [crater-fayrouz.me](https://crater-fayrouz.me/login) | Sign in, open draft invoice `DEMO-001`, and show the dashboard. |
| Portainer | [portainer.crater-fayrouz.me](https://portainer.crater-fayrouz.me/) | Open **Crater K3s (local)** and list pods, workloads, and services. |
| Adminer | [dbadmin.crater-fayrouz.me](https://dbadmin.crater-fayrouz.me/) | Connect to the `mysql` service, select `crater_fresh`, and show the `invoices` table. |
| Traefik | [traefik.crater-fayrouz.me/dashboard/](https://traefik.crater-fayrouz.me/dashboard/) | Show the four host-based routers and their backends. |

All four routes use publicly trusted HTTPS. Adminer and Traefik require an additional gateway login; Portainer requires its own login. No credentials are stored in this repository.

## Architecture

```mermaid
flowchart TD
  U[Browser] --> DNS[Namecheap DNS]
  DNS --> IP[Azure static public IPv4]
  IP --> T[Traefik on K3s: TLS and host routing]
  CM[cert-manager / Let's Encrypt] --> T
  T --> N[Crater Nginx: ClusterIP]
  N --> P[Crater PHP-FPM: custom Docker Hub image]
  P --> M[MySQL 8: ClusterIP]
  T --> A[Adminer: ClusterIP]
  A --> M
  T --> PT[Portainer: ClusterIP]
  PT --> K[Kubernetes API: read access]
  T --> D[Traefik dashboard]
  M --> V[(MySQL local-path PVC)]
  P --> S[(Crater local-path PVC)]
  PT --> PV[(Portainer local-path PVC)]
```

- **Host:** Azure for Students, Austria East, `Standard_B2als_v2`, 2 vCPUs and 4 GiB RAM, Ubuntu Server 24.04 LTS x64. K3s `v1.37.3+k3s1` runs on the VM.
- **Networking:** The VM firewall allows HTTP for Let's Encrypt and TCP 443 for HTTPS. SSH, MySQL, and the Kubernetes management API are not open to the public. Only Traefik handles public web traffic. The implementation does not use a separately billed Azure Load Balancer.
- **Storage:** K3s `local-path` provisions 5 GiB for MySQL, 2 GiB for Crater, and 2 GiB for Portainer. These claims persist across pod replacement. They are on one VM's managed OS disk, so this demo is not highly available and deleting that disk removes its data.

## Custom Docker image

I cloned the assigned [Crater source](https://github.com/crater-invoice-inc/crater), built the application with `docker build` using my [Dockerfile](Dockerfile), and pushed my image to my [Docker Hub repository](https://hub.docker.com/r/fayrouz123mejdoub/crater-custom/tags). This is the custom PHP-FPM application image, not an official prebuilt Crater application image. Nginx, MySQL, and Adminer use their respective upstream images.

```bash
# Run in this repository with the Crater source checkout in ./crater.
docker build -t fayrouz123mejdoub/crater-custom:v3 .
docker push fayrouz123mejdoub/crater-custom:v3
```

The source directory and local `.env` do not belong in this Git repository. The live deployment was promoted to the immutable image reference from the verified GitHub Actions run:

```text
fayrouz123mejdoub/crater-custom@sha256:047424c6615ab6f02c95139e6a321cf7378522be26e59e4d657b683cf4ebbb26
```

## Verification

| Requirement | Verified result |
| --- | --- |
| Azure Kubernetes and custom domain | K3s node Ready; all four URLs returned trusted TLS. |
| Custom build and Docker Hub | Personal `v3` tag confirmed; CI pulled and tested it, and the tested digest was promoted to Azure. |
| Persistent MySQL and Adminer | All three PVCs Bound; authenticated Adminer access verified; `DEMO-001` remained in MySQL after the MySQL pod was replaced. |
| Traefik ingress | Authenticated dashboard API showed the live host rules. Non-Traefik services are internal ClusterIP services. |
| Portainer | A local Kubernetes environment is registered; authenticated pod and service lists were checked. |
| Crater | Normal login passed. Draft invoice `DEMO-001` was created and retained; no invoice email was sent. |
| Probes and autoscaling | Startup, readiness, and liveness probes on the demo deployments. The HPA scaled Nginx from 1 to 2 Ready pods under a bounded CPU test and returned to 1. |
| Kubernetes Secrets | Runtime credentials in Opaque Secrets; K3s Secrets encryption enabled. Only secret names and types appear in evidence. |
| CI/CD | [Hosted Actions run #1](https://github.com/fairouzmajdoub2003-code/crater-kubernetes-cloud-deployment/actions/runs/50043597263) passed. It checked the app in disposable K3s, verified persistence after a MySQL pod replacement, and published the tested digest. I used that artifact for a verified, manual Azure release promotion. Automatic GitHub-to-Azure production deployment is not enabled. |

## Demo commands

Run these on the Azure VM, for example from the signed-in Azure portal using **VM → Run command → RunShellScript**. The VM does not expose SSH for the demo.

```bash
sudo k3s kubectl get nodes -o wide
sudo k3s kubectl get all
sudo k3s kubectl get pods,svc -n portainer
sudo k3s kubectl get pods,svc -n kube-system
sudo k3s kubectl get ingressroute -A
sudo k3s kubectl get certificate -A
sudo k3s kubectl get pvc -A
sudo k3s kubectl get hpa
sudo k3s kubectl get secret mysql-secret crater-secret crater-edge-auth
```

The repository’s `k8s/` files contain the local setup and cloud-preparation examples. The live K3s deployment uses the default local-path class, production HTTPS, protected admin routes, and bounded HPA. Do not blindly apply the local or staging manifests over the live cluster.

## Azure cost estimate

| Resource | Rate |
| --- | ---: |
| Standard B2als v2 Linux compute | $0.0432/hour |
| 30 GiB OS Standard SSD, billed at the E4 tier | $2.40/month, prorated |
| One Standard static public IPv4 | $0.005/hour |

Estimated base cost: about **$8.65 for seven days** and **$16.60 from provisioning on December 17 through the end of December 30**. Disk operations and bandwidth can add small variable charges. This is an estimate, not a final bill. Azure for Students spending limit remains enabled; the approved cap is **$18 in student credit**, with no out-of-pocket payment. The cost calculation uses the Azure portal VM quote and the [Azure Retail Prices API](https://learn.microsoft.com/en-us/rest/api/cost-management/retail-prices/azure-retail-prices).

## Cleanup after the availability window

Export any demo evidence or database data you need. Restore the previous DNS records as appropriate. Then remove only the demo VM and its dedicated OS disk, NIC, static public IPv4, NSG, VNet and SSH public-key resource after checking that nothing else uses them. Do not delete the existing `crater-project-rg` resource group. Deallocating the VM stops compute charges, but disk and IP charges can continue until those resources are deleted.
