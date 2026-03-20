#!/bin/bash

sudo dnf update -y

sudo dnf config-manager --add-repo=https://download.docker.com/linux/centos/docker-ce.repo

# To verify which version of docker is available for installation
# sudo dnf list docker-ce

sudo dnf install docker-ce --nobest -y
sudo systemctl start docker
sudo systemctl enable docker

# Get current user and add to 'docker' group
sudo usermod -aG docker $USER
