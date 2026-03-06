#!/bin/bash

# Update package lists
sudo apt update

# Upgrade packages
sudo apt upgrade -y

# Install xdotool and unclutter
sudo apt install -y xdotool unclutter

# Install xprintidle
sudo apt install -y xprintidle

# Enable SSH
sudo systemctl enable ssh
sudo systemctl start ssh

# Check if SSH is already enabled
if systemctl is-active --quiet ssh; then
    echo "SSH is already enabled."
else
    echo "Failed to enable SSH."
fi

# Check if Chromium or Chromium-browser is installed
if ! command -v chromium &> /dev/null && ! command -v chromium-browser &> /dev/null; then
    echo "Chromium is not installed. Installing..."
    # Install Chromium (assuming you're using a package manager like apt)
    sudo apt update
    sudo apt install chromium-browser
    echo "Chromium installed successfully."
else
    echo "Chromium is already installed."
fi

# Reboot system
sudo reboot
