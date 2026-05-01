# Helm Values

## Private values

Sensitive data lives in `*-private.*` files that are `.gitignore`d. The public files either work as a merge base or exist as reference only.

### Deploying

Most charts: merge the public and private file.

```bash
helm upgrade --install pihole pihole/pihole \
  -f helm/pihole.yml \
  -f helm/pihole-private.yml
```

Homepage is different — the private file is the complete deployable values file (helm can't deep-merge list items like services):

```bash
helm upgrade --install homepage homepage/homepage \
  -f helm/homepage-private.yml
```

Firewall script needs its variables sourced first:

```bash
source config/firewall-private.sh && bash config/firewall.sh
```

Raw manifests in `manifests/` — apply the private file directly:

```bash
kubectl apply -f manifests/deployments/vpn-private.yml
```

### What's where

| Public | Private | What's extracted |
|--------|---------|-----------------|
| `helm/pihole.yml` | `helm/pihole-private.yml` | DNS map, revServers subnet |
| `helm/homepage.yml` | `helm/homepage-private.yml` | Full deployable file (weatherapi key, internal IPs) |
| `helm/prometheus.yml` | `helm/prometheus-private.yml` | Discord webhook, etcd scrape targets |
| `helm/longhorn.yml` | `helm/longhorn-private.yml` | Hetzner backup target URL |
| `helm/minecraft.yml` | `helm/minecraft-private.yml` | Xbox Live XUIDs |
| `config/firewall.sh` | `config/firewall-private.sh` | Node IPs, admin IPs, home subnet |
| `manifests/deployments/vpn.yml` | `manifests/deployments/vpn-private.yml` | WireGuard secret |
| `manifests/middleware/traefik-tlsoptions.yaml` | `manifests/middleware/traefik-tlsoptions-private.yaml` | CA certificate |
| `manifests/longhorn/hetzner-backuptarget.yml` | `manifests/longhorn/hetzner-backuptarget-private.yml` | Hetzner backup target manifest |
| `manifests/certs/letsencrypt-clusterissuer.yml` | `manifests/certs/letsencrypt-clusterissuer-private.yml` | ACME email |
