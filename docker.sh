#!/bin/bash
set -e

# Remove old versions (if any)
printf "Instaling Docker...,Removing old versions (if any)..... \n"
sudo apt-get remove -y docker docker-engine docker.io containerd runc || true

# Set up Docker’s official repository
printf "Setting up Docker’s official repository..... \n"
sudo apt-get update
sudo apt-get install -y ca-certificates curl gnupg

sudo install -m 0755 -d /etc/apt/keyrings

curl -fsSL https://download.docker.com/linux/ubuntu/gpg | \
sudo gpg --dearmor -o /etc/apt/keyrings/docker.gpg

sudo chmod a+r /etc/apt/keyrings/docker.gpg

echo \
"deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
https://download.docker.com/linux/ubuntu \
$(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

sudo apt-get update

# List available versions
# printf "Listing available versions..... \n"
# apt-cache madison docker-ce

# read -p "Enter the required version EXACTLY as shown above: " VERSION
# echo

# Install a specific Docker version
printf "Installing a specific Docker version..... \n"
sudo apt-get install -y \
docker-ce="5:29.2.1-1~ubuntu.22.04~jammy" \
docker-ce-cli="5:29.2.1-1~ubuntu.22.04~jammy" \
containerd.io

# Install Docker Compose  plugin
printf "Installing Docker Compose  plugin..... \n"
sudo apt-get install -y docker-compose-plugin

docker --version

docker compose version

echo "Installed"

