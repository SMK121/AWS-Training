#!/bin/bash

# =========================
# DEMO SCRIPT
# =========================

# Update system packages
echo "Running system update..."
sudo apt update -y

# Upgrade packages
sudo apt upgrade -y

# Create a test file
echo "Hello Group Demo" > demo.txt

# Show file content
cat demo.txt

echo "Demo complete!"