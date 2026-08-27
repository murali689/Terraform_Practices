#!/bin/bash

# Exit immediately if a command fails
set -e

# Update package repository
apt-get update -y

# Install Nginx
apt-get install -y nginx

# Create a simple custom web page
cat > /var/www/html/index.html <<EOF
<!DOCTYPE html>
<html>
<head>
    <title>Terraform Nginx Server</title>
</head>
<body>
    <h1>Welcome to Nginx!</h1>
    <p>Nginx was installed automatically using Terraform.</p>
    <p>Server: Azure Linux VM</p>
</body>
</html>
EOF

# Start Nginx
systemctl start nginx

# Enable Nginx to start automatically after reboot
systemctl enable nginx

# Check Nginx status
systemctl is-active nginx