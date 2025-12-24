#!/bin/bash

# Post-install steps
echo "Setting up CUDA environment variables..."
export PATH=/usr/local/cuda-13.0/bin${PATH:+:${PATH}}
export LD_LIBRARY_PATH=/usr/local/cuda-13.0/lib64${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}
echo "export PATH=/usr/local/cuda-13.0/bin${PATH:+:${PATH}}" >> $HOME/.bashrc
echo "export LD_LIBRARY_PATH=/usr/local/cuda-13.0/lib64${LD_LIBRARY_PATH:+:${LD_LIBRARY_PATH}}" >> $HOME/.bashrc

# Verify CUDA installation
echo "Verifying CUDA installation..."
nvcc --version

# Display a message to the user
echo "Post-install steps completed."

