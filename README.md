# k3s

Home cluster. k3s on bare metal, Longhorn for storage, Traefik for ingress.

## What's on here

| Service                | Purpose                                    |
|------------------------|--------------------------------------------|
| Pi-hole + Cloudflared  | DNS ad-blocking, local DNS, DoH upstream   |
| Immich + CloudNativePG | Photo management, Postgres with VectorChord |
| Prometheus + Grafana   | Monitoring and dashboards                  |
| Loki + Alloy           | Log aggregation                            |
| Alertmanager           | Alerts to Discord                          |
| Longhorn               | Distributed storage, backups to Hetzner    |
| Traefik + cert-manager | Ingress, TLS via Let's Encrypt             |
| Homepage               | Dashboard                                  |
| Minecraft Bedrock      | Survival server for the kids               |
| Kyverno                | Pod security policies                      |
| Sluice                 | Rate limiter                               |

## Layout

```
helm/         Helm values per service
manifests/    Raw k8s manifests (dashboards, middleware, alerts, etc)
config/       Node-level config (Alloy, firewall, Pi-hole TOML)
```

## Private values

Anything with IPs, keys, or personal data lives in `*-private.*` files (`.gitignore`d). Public files have REDACTED placeholders or exist as structural reference.

Deploy instructions and the full split table are in [`helm/README.md`](helm/README.md).
