# nas-falkordb

Komodo-managed FalkorDB stack for Ahara services running on TrueNAS.

## Scope

- This repo owns the TrueNAS Docker Compose configuration for FalkorDB.
- Do not add project-owned wrapper images unless the upstream image cannot be configured safely.
- Runtime deployment uses Ahara's shared TrueNAS/Komodo workflow with `truenas_images: false`.
- Secrets are referenced by SSM path in `secret-paths.yml`; never commit secret values.
- Run `make ci` before handoff after changing files.

## Stack

- FalkorDB Redis-compatible graph database on port `23000`.
- FalkorDB browser UI on port `23001`.

## Platform Boundaries

- Keep Komodo Compose/configuration in this repo.
- Keep AWS reverse proxy routes, DNS, SSM parameters, and database registration in `ahara-infra`.
- Keep shared workflow and deployment guidance in `ahara`.
