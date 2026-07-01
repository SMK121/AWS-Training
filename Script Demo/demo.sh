#!/bin/bash

# DEMO SCRIPT

echo "Running system update..."
sudo apt update -y

sudo apt upgrade -y

echo "Hello Group Demo" > demo.txt

cat demo.txt

echo "Demo complete!"