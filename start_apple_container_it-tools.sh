#!/bin/sh
set -eu

# https://github.com/apple/container
# Upgrade container: /usr/local/bin/update-container.sh

container system start
container run -d --memory 2g --name it-tools -p 8080:80 corentinth/it-tools:latest
# https://hub.docker.com/r/corentinth/it-tools

echo "Container it-tools running"