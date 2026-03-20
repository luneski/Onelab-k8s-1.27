#!/bin/bash

sudo yum install dnf

# update the DNF package repository cache
sudo dnf makecache

# To enable EPEL repository, install the epel-release package
sudo dnf install epel-release -y

# update the DNF package repository cache again
sudo dnf makecache

# Install Ansible
sudo dnf install ansible -y

# Create the ansible log file
sudo touch /var/log/ansible.log

# Provide permissions for ansible log file
sudo chmod 666 /var/log/ansible.log

# Update Ansible hosts file for local connection
sudo sed -i '$ a localhost ansible_connection=local' /etc/ansible/hosts

# Update Ansible configuration file with logs path
sudo sed -i '13 a log_path = /var/log/ansible.log' /etc/ansible/ansible.cfg
