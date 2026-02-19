#!/usr/bin/env bash

set -euo pipefail

#############################################
# Configuration
#############################################

ORG_ROOT="https://git.communitycoins.org/Communitycoins.Rooty"
ORG_CORES="https://git.communitycoins.org/Rings-Of-Trust"
DEFAULT_TAG="communitycoins-$(date +%Y.%m)"

COIN="${1:-}"
TAG="${2:-$DEFAULT_TAG}"

NETWORK_FLAG=""
if [[ "${3:-}" == "--host-network" ]]; then
  NETWORK_FLAG="--network=host"
fi

if [ -z "$COIN" ]; then
  echo "Usage: $0 <coin> [ecosystem-tag]"
  echo "Example: $0 emark communitycoins-2026.01"
  exit 1
fi

echo "======================================"
echo "CommunityCoins Sovereign Build"
echo "Coin: $COIN"
echo "Tag:  $TAG"
echo "======================================"

#############################################
# Helper: clone or update repo
#############################################

clone_or_update() {
  local repo_url="$1"
  local dir="$2"

  if [ -d "$dir" ]; then
    echo "Updating $dir..."
    git -C "$dir" fetch --all

    if [ "$TAG" = "dev" ] || [ "$TAG" = "latest" ]; then
      echo "Pulling latest changes (development mode)..."
      git -C "$dir" pull
    else
      echo "Checking out $TAG..."
      git -C "$dir" checkout "$TAG"
    fi
  else
    echo "Cloning $dir..."
    git clone "$repo_url" "$dir"

    if [ "$TAG" != "dev" ] && [ "$TAG" != "latest" ]; then
      git -C "$dir" checkout "$TAG"
    fi
  fi
}

#############################################
# 1. Berkeley DB
#############################################

clone_or_update "$ORG_ROOT/berkeley-db-4.8" "berkeley-db-4.8"

docker build $NETWORK_FLAG \
  -t communitycoins/berkeley-db-4.8:24.04 \
  ./berkeley-db-4.8

#############################################
# 2. cc-init
#############################################

clone_or_update "$ORG_ROOT/cc-init" "cc-init"

docker build $NETWORK_FLAG \
  -t communitycoins/cc-init:$TAG \
  ./cc-init

#############################################
# 3. ROT
#############################################

clone_or_update "$ORG_ROOT/Ring-Of-Trust-service" "rot"

docker build $NETWORK_FLAG \
  -t communitycoins/rot:$TAG \
  ./rot

#############################################
# 4. Core
#############################################

clone_or_update "$ORG_CORES/$COIN" "$COIN"

COIN_LC="${COIN,,}"
docker build $NETWORK_FLAG \
  -t communitycoins/$COIN_LC:24.04 \
  ./"$COIN"

#############################################
# Done
#############################################

echo "======================================"
echo "Build complete."
echo "You can now run:"
echo "cd cc-deploy/coins/$COIN"
echo "docker compose up -d"
echo "======================================"
