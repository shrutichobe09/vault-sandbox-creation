#!/bin/bash

# Update and install Docker
apt-get update -y
apt-get install -y docker.io

# Enable and start Docker service
systemctl enable docker
systemctl start docker

# Initialize Docker Swarm
docker swarm init --advertise-addr $(curl -s http://metadata.google.internal/computeMetadata/v1/instance/network-interfaces/0/ip -H "Metadata-Flavor: Google")

# Create token files for worker and manager
docker swarm join-token worker -q > /tmp/worker-token.txt
docker swarm join-token manager -q > /tmp/manager-token.txt
