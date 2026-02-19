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
| `cc-init` | Deterministic provisioning |
| `rot` | Trust & verification layer |
| `cc-deploy` | Orchestration & version alignment |

`cc-deploy` ensures that operators can deploy a full core + ROT environment with minimal friction and maximum determinism.

---

## Requirements

- Docker Engine (modern version)
- Docker Compose **v2 or newer**

## Mode A — Registry-Based (Default)

- Fast.
- Zero-touch.
- Prebuilt, version-pinned images.
- Used by most operators.

To run a single coin-node:
```
git clone https://github.com/communitycoins/cc-deploy.git
cd cc-deploy/coins/<coin>
docker compose up -d
```

## Mode B — Sovereign Local Build Mode

- Fully reproducible.
- No central image dependency.
- Everything built from source.

Used by:
- Exchanges
- Auditors
- Sovereign operators
- Decentralisation purists

This mode is further described in [Sovereign Local Build Mode](https://git.communitycoins.org/Communitycoins.Rooty/cc-deploy/src/branch/main/Sovereign-Local-Build-Mode.md)

# cc-deploy planned structure

```
cc-deploy/
│
├── README.md
├── VERSIONING.md
├── requirements.md
│
├── templates/
│   └── generic-compose.yml
│
├── coins/
│   ├── emark/
│   │   ├── docker-compose.yml
│   │   └── README.md
│   │
│   ├── auroracoin/
│   │   ├── docker-compose.yml
│   │   └── README.md
│   │
│   └── cdn/
│       ├── docker-compose.yml
│       └── README.md
│
├── multi-coin/
│   ├── example-dual.yml
│   └── example-cluster.yml
│
└── scripts/
    └── sanity-check.sh
```