#!/bin/bash

echo "=== Removing Dummy Systemd Service ==="

# Stop service
echo "Step 1: Stopping dummy.service..."
sudo systemctl stop dummy.service

# Disable service
echo "Step 2: Disabling dummy.service..."
sudo systemctl disable dummy.service

# Remove service file
echo "Step 3: Removing service file..."
sudo rm /etc/systemd/system/dummy.service

# Remove script
echo "Step 4: Removing script..."
sudo rm /usr/local/bin/dummy.sh

# Reload systemd daemon
echo "Step 5: Reloading systemd daemon..."
sudo systemctl daemon-reload

echo ""
echo "=== Teardown Complete! ==="
