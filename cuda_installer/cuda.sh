#!/bin/bash

# NVIDIA CUDA 12.6 + cuDNN + Driver Install Script for Ubuntu 24.04 (RTX 4090 AI Setup)
# Run as non-root user with sudo access. Reboot required after driver step.

set -e  # Exit on error

# echo "=== Step 1: Update system and install prerequisites ==="
# sudo apt update && sudo apt upgrade -y
# sudo apt install -y build-essential linux-headers-$(uname -r) gcc wget curl

# echo "=== Step 2: Purge old NVIDIA packages (if any) ==="
# sudo apt purge -y '*nvidia*' '*cuda*' '*cublas*' '*cufft*' '*curand*' '*cusolver*' '*cusparse*' '*npp*' '*nvjpeg*'
# sudo apt autoremove -y

# echo "=== Step 3: Install NVIDIA Driver 580 (recommended for RTX 4090 + CUDA 12.6) ==="
# sudo ubuntu-drivers install nvidia:580
# echo "Driver installed. REBOOT NOW and re-run this script from Step 4 onward."
# echo "Press Enter after reboot to continue..."
# read -p ""

echo "=== Step 4: Verify driver installation ==="
nvidia-smi  # Should show RTX 4090 and Driver Version ~580.xx

echo "=== Step 5: Install CUDA Toolkit 12.6 (deb network repo) ==="
wget https://developer.download.nvidia.com/compute/cuda/repos/ubuntu2404/x86_64/cuda-keyring_1.1-1_all.deb
sudo dpkg -i cuda-keyring_1.1-1_all.deb
sudo apt update
sudo apt install -y cuda-toolkit-12-6

echo "=== Step 6: Install cuDNN 9.x (latest for CUDA 12.6; for DL frameworks) ==="
# Using cuDNN 9.5.1 as example (adjust version if needed from NVIDIA site)
wget https://developer.download.nvidia.com/compute/cudnn/9.5.1/local_installers/cudnn-local-repo-ubuntu2404-9.5.1_1.0-1_amd64.deb
sudo dpkg -i cudnn-local-repo-ubuntu2404-9.5.1_1.0-1_amd64.deb
sudo cp /var/cudnn-local-repo-ubuntu2404-9.5.1/cudnn-*-keyring.gpg /usr/share/keyrings/
sudo apt update
sudo apt install -y libcudnn9-cuda-12 libcudnn9-dev-cuda-12  # Runtime + dev packages

echo "=== Step 7: Set environment variables in ~/.bashrc ==="
echo 'export PATH=/usr/local/cuda-12.6/bin${PATH:+:$PATH}' >> ~/.bashrc
echo 'export LD_LIBRARY_PATH=/usr/local/cuda-12.6/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}' >> ~/.bashrc
source ~/.bashrc

echo "=== Step 8: Verification ==="
nvidia-smi  # Driver + CUDA version (should show 12.6)
nvcc --version  # CUDA compiler (12.6)
echo "Installation complete! Reboot recommended. For AI: Install PyTorch/TensorFlow next."

# Cleanup temp files
rm -f cuda-keyring_1.1-1_all.deb cudnn-local-repo-ubuntu2404-9.5.1_1.0-1_amd64.deb