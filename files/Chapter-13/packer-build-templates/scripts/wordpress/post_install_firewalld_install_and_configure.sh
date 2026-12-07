#!/bin/bash

# Install Firewalld, enable, and configure the firewall to accept traffic on port 80 (http) and 22 (SSH)
# When doing sudo apt install, use the -y option to auto accept the installation prompt otherwise
# your installation will hang forever waiting for a Y key to be pressed
sudo apt install -y firewalld
sudo systemctl enable firewalld
sudo systemctl start firewalld
sudo firewall-cmd --permanent --add-service=http
sudo firewall-cmd --permanent --add-service=ssh
sudo firewall-cmd --reload
