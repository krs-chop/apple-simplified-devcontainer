#!/bin/sh
set -eu

# https://github.com/apple/container
# Upgrade container: /usr/local/bin/update-container.sh

PROJECT_DIR="$HOME/Documents/projects/code"
CONTAINER_NAME="apple-devcontainer"
#IMAGE="mcr.microsoft.com/dotnet/sdk:9.0-bookworm-slim" #Building from this script
#IMAGE="devcontainer" #Building from Dockerfile in PROJECT_DIR
IMAGE="mcr.microsoft.com/devcontainers/base:dev-bookworm" #Building from this script

if [ ! -d "$PROJECT_DIR" ]; then
  echo "Project directory not found: $PROJECT_DIR" >&2
  exit 1
fi

container system start

# Build container
container build -t devcontainer "$PROJECT_DIR"

# Recreate the container so changes to this script take effect.
#container rm -f "$CONTAINER_NAME" 2>/dev/null || true

container run -d --name "$CONTAINER_NAME" \
  --memory 4g \
  --volume "$PROJECT_DIR:/workspace" \
  --workdir /workspace \
  "$IMAGE" \
  sleep infinity

echo "VScode: Shift+CMD+P then select Dev Containers: Attach to Running Apple Container"
