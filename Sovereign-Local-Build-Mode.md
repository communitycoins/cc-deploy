
# Sovereign-Local-Build-Mode

## Operators may build all components locally.

This removes dependency on any central container registry.

Step 1 — Build **Berkeley DB**
```
git clone -b communitycoins-2026.01 https://git.communitycoins.org/Communitycoins.Rooty/berkeley-db-4.8
cd berkeley-db-4.8
docker build -t communitycoins/berkeley-db-4.8:24.04 .
```
Step 2 — Build **cc-init**
```
git clone -b communitycoins-2026.01 https://git.communitycoins.org/Communitycoins.Rooty/cc-init
cd cc-init
docker build -t communitycoins/cc-init:1.0.0 .
```
Step 3 — Build **ROT**
```
git clone -b communitycoins-2026.01 https://git.communitycoins.org/Communitycoins.Rooty/Ring-Of-Trust-service
cd Ring-Of-Trust-service
docker build -t communitycoins/rot:1.0.0 .
```
Step 4 — Build **Core**
```Example eMark
git clone -b communitycoins-2026.01 https://git.communitycoins.org/Rings-Of-Trust/eMark
cd eMark
docker build -t communitycoins/emark:24.04 .
```
Step 5 — Deploy
```Example eMark
git clone -b communitycoins-2026.01 https://github.com/communitycoins/cc-deploy
cd cc-deploy/coins/emark
docker compose up -d
```