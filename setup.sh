#!/bin/bash

echo "=== Setting up Dummy Systemd Service ==="

# Step 1: Make script executable
echo "Step 1: Making dummy.sh executable..."
chmod +x dummy.sh

# Step 2: Copy script to /usr/local/bin
echo "Step 2: Copying dummy.sh to /usr/local/bin..."
sudo cp dummy.sh /usr/local/bin/dummy.sh

# Step 3: Copy service file to systemd directory
echo "Step 3: Copying dummy.service to /etc/systemd/system..."
sudo cp dummy.service /etc/systemd/system/dummy.service

# Step 4: Reload systemd daemon
echo "Step 4: Reloading systemd daemon..."
sudo systemctl daemon-reload

# Step 5: Enable service
echo "Step 5: Enabling dummy.service..."
sudo systemctl enable dummy.service

# Step 6: Start service
echo "Step 6: Starting dummy.service..."
sudo systemctl start dummy.service

echo ""
echo "=== Setup Complete! ==="
echo ""
echo "Service Status:"
sudo systemctl status dummy.service
