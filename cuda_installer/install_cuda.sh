#!/bin/bash

# Verify You Have a CUDA-Capable GPU
echo "Verifying CUDA-Capable GPU..."
lspci | grep -i nvidia

# Check if the OS is Ubuntu 22.04 LTS
echo "Verifying OS version..."
if [ -f /etc/os-release ]; then
    . /etc/os-release
    if [ "$ID" == "ubuntu" ] && [ "$VERSION_ID" == "24.04" ]; then
        echo "OS is Ubuntu 24.04 LTS."
    else
        echo "This script is intended for Ubuntu 24.04 LTS."
        echo "Current OS: $ID $VERSION_ID"
        exit 1
    fi
else
    echo "Unable to determine OS version."
    exit 1
fi

# Install CUDA Toolkit
echo "Installing CUDA Toolkit..."
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
sudo apt-get update

sudo ubuntu-drivers install nvidia:580
echo "Press Enter after reboot to continue..."
read -p ""


sudo apt-get -y install cuda-toolkit
sudo apt-get -y install nvidia-gds

# Reboot the system
echo "Rebooting the system..."
sudo reboot

cmake -B build -DGGML_CUDA=ON
cmake --build build --config Release
 