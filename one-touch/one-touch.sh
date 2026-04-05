#!/usr/bin/env bash

# Add --no-cache to rebuild from scratch
# Precede with # to prevent the build
# use 'docker images' to see the results. Images are environments ready to use

docker compose -f communitycoins-bootstrap.yml build
docker compose -p auroracoin --env-file env/auroracoin.env build
docker compose -p bolivarcoin --env-file env/bolivarcoin.env build
docker compose -p canadaecoin --env-file env/canadaecoin.env build
docker compose -p cryptoescudo --env-file env/cryptoescudo.env build
docker compose -p egulden --env-file env/egulden.env build
docker compose -p emark --env-file env/emark.env build
docker compose -p fujicoin --env-file env/fujicoin.env build
docker compose -p kobocoin --env-file env/kobocoin.env build
docker compose -p mazacoin --env-file env/mazacoin.env build
docker compose -p pakcoin --env-file env/pakcoin.env build
docker compose -p russianbitcoin --env-file env/russianbitcoin.env build

# Bring the desired daemons and their Rot-companion up one by one using 'up -d'
# Before you do you might want to change the env-file eith respect to HOST_DATA_DIR, RPC_PORT and ROT_LISTEN_ADDR
# Depending on your environment you might need to open ROT_LISTEN_ADDR (specified in the .env file) in your firewall 
#
# example:
# docker compose -p auroracoin --env-file env/auroracoin.env up -d
#...

# Usefull commands:
# docker ps -a --format 'table {{.Names}}\t{{.Status}}'
# docker stats --no-stream --format "table {{.Name}}\t{{.MemUsage}}" | sort -k2 -h

# To enter a container and execute rpc-commands:
#
# docker exec -it auroracoin_core bash
# auroracoin-cli -datadir=/data/blockchain -rpcuser=ccuser -rpcpassword=ccpass getinfo
# 
