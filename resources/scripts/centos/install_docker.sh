#!/bin/bash

# Install the yum-utils package (which provides the yum-config-manager utility) and set up the stable repository

sudo yum install -y yum-utils
sudo yum-config-manager \
    --add-repo \
    https://download.docker.com/linux/centos/docker-ce.repo

# Install Docker Engine
sudo yum install docker-ce docker-ce-cli containerd.io -y

# Start Docker
sudo systemctl start docker

# Enable Docker
sudo systemctl enable docker
