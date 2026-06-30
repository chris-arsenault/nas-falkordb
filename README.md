# nas-falkordb

Komodo-managed FalkorDB stack for TrueNAS.

This repo manages upstream-image configuration only. It does not build or push
project-owned images; Ahara CI validates the Compose file and asks Komodo to
deploy the upstream FalkorDB image.

## Service

| Service | Purpose | TrueNAS Port |
| --- | --- | --- |
| FalkorDB | Redis-compatible graph database | `192.168.66.3:23000` |
| FalkorDB Browser | Web UI for graph inspection and queries | `192.168.66.3:23001` |

## Local Checks

```bash
make ci
```

The check validates `compose.yaml` with `.env.example` and verifies required
platform files exist.

## Persistence

FalkorDB data is stored on the TrueNAS host at:

```text
/mnt/apps/apps/nas-falkordb/data
```

The container mounts that path at FalkorDB's persistent data directory.

## Deployment

`platform.yml` declares this as a vendor TrueNAS stack:

```text
stack: [vendor]
truenas: true
truenas_images: false
```

Komodo deploys `compose.yaml` directly from this repository. AWS-facing
networking such as reverse proxy routes or DNS belongs in `ahara-infra`.
