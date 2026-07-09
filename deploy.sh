#!/bin/bash
set -e

echo "========================================="
echo "  ATAO Trucking - Deployment Script"
echo "========================================="

# Update system
echo "[1/6] Updating system packages..."
sudo apt-get update -y && sudo apt-get upgrade -y

# Install Node.js 18
echo "[2/6] Installing Node.js..."
if ! command -v node &> /dev/null; then
    curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
    sudo apt-get install -y nodejs
else
    echo "  Node.js already installed: $(node -v)"
fi

# Install PM2
echo "[3/6] Installing PM2 process manager..."
if ! command -v pm2 &> /dev/null; then
    sudo npm install -g pm2
else
    echo "  PM2 already installed"
fi

# Install Nginx
echo "[4/6] Installing and configuring Nginx..."
if ! command -v nginx &> /dev/null; then
    sudo apt-get install -y nginx
fi

# Copy nginx config
sudo cp nginx/atao-trucking.conf /etc/nginx/sites-available/atao-trucking
sudo ln -sf /etc/nginx/sites-available/atao-trucking /etc/nginx/sites-enabled/atao-trucking
sudo rm -f /etc/nginx/sites-enabled/default
sudo nginx -t && sudo systemctl restart nginx
sudo systemctl enable nginx

# Install app dependencies
echo "[5/6] Installing app dependencies..."
npm install

# Start/restart with PM2
echo "[6/6] Starting application with PM2..."
pm2 stop atao-trucking 2>/dev/null || true
pm2 delete atao-trucking 2>/dev/null || true
pm2 start server.js --name atao-trucking
pm2 save
pm2 startup systemd -u $USER --hp $HOME | tail -1 | sudo bash

echo ""
echo "========================================="
echo "  Deployment complete!"
echo "  Site is live at http://$(hostname -I | awk '{print $1}')"
echo "========================================="
