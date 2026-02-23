# CommunityCoins Deployment (cc-deploy)

`cc-deploy` is the canonical orchestration layer for running CommunityCoins infrastructure.

It provides production-ready Docker Compose configurations for:

- Legacy Bitcoin-era core forks
- The CommunityCoins Ring-of-Trust (ROT) layer
- Deterministic provisioning via `cc-init`

This repository does not contain protocol software.
It defines how protocol software is deployed.

---

## Philosophy

CommunityCoins preserves legacy core forks unmodified.

To achieve reproducible and decentralized infrastructure, we separate concerns:

| Layer | Responsibility |
|-------|---------------|
| Core repositories | Protocol software + Docker image |
| `cc-deploy` | Deterministic orchestration |
| `rot` | Trust & verification layer |

`cc-deploy` ensures that operators can deploy an up to date full core + optional ROT environment with minimal friction and maximum determinism.

---

## Requirements

- Docker Engine (modern version)
- Docker Compose **v2 or newer**

## Sovereign Local Build Mode

- Fully reproducible.
- No central image dependency.
- Everything built from source.

```
git clone https://git.communitycoins.org/Communitycoins.Rooty/cc-deploy
docker compose -p <coin> --env-file <coin>.env up -d
```

## What happens

- Compose sees: cc_bdb:24.04 doesn't exist and starts to build Dockerfile.bdb
- Compose builds Dockerfile.<coin>
- Compose builds rot
- Containers start

Next coin: (if desired)

- cc_bdb already exists; No rebuild
- Compose builds Dockerfile.<coin2>
- Compose builds coin2
- Containers start

Used by:
- Exchanges
- Auditors
- Sovereign operators
- Decentralisation purists

Operational instructions are further described in [Sovereign Local Build Mode](https://git.communitycoins.org/Communitycoins.Rooty/cc-deploy/src/branch/main/Sovereign-Local-Build-Mode.md)

