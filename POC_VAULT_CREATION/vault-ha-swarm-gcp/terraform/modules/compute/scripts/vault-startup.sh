#!/bin/bash

# Update and install Docker
apt-get update -y
apt-get install -y docker.io

# Enable and start Docker
systemctl enable docker
systemctl start docker

# Retrieve join token from Bastion host metadata server or replace with fixed token via Terraform variable
# NOTE: For production, securely inject the token and bastion IP via metadata or config management

# Join the Docker Swarm (replace the <token> and <bastion-ip> via Terraform variables or secrets mgmt)
SWARM_JOIN_TOKEN="<REPLACE_WITH_JOIN_TOKEN>"
BASTION_IP="<REPLACE_WITH_BASTION_INTERNAL_IP>"

docker swarm join --token $SWARM_JOIN_TOKEN $BASTION_IP:2377
