# Custom Domain and HTTPS Preparation

## Local demonstration domains

- `crater.local`
- `adminer.local`
- `portainer.local`

These names require local DNS or a hosts-file entry and are not public domains.

## Cloud DNS

Replace `crater.example.com` with the approved custom domain.

1. Deploy Traefik and retrieve the ingress LoadBalancer IP or hostname.
2. Create a public DNS `A` record for the chosen domain pointing to the ingress IP.
3. If the provider gives a hostname instead of an IP, use a `CNAME` record.
4. Do not create paid DNS or hosting resources until the owner approves.
5. Wait for DNS propagation and verify resolution.

## HTTPS

1. Install cert-manager in the Kubernetes cluster.
2. Replace `REPLACE_WITH_OWNER_EMAIL` in `cluster-issuer.yaml`.
3. Apply the staging issuer and the domain Ingress.
4. Verify the staging certificate in the browser.
5. Replace the issuer with a production issuer only after staging succeeds.

No TLS certificate or paid resource is created by the prepared files.
