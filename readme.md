# Llama 3 loader

# Build for Cuda
git clone https://github.com/ggml-org/llama.cpp
cd llama.cpp

cmake -B build -DGGML_CUDA=ON -DLLAMA_CURL=OFF -DGGML_CCACHE=OFF
cmake --build build --config Release


#### run GPT-20B on RTX4090 24GB vram
llama-server -m /home/gpt/ai_project/llama_loader/ai_models/gpt-oss-20b-mxfp4.gguf --ctx-size 0 --jinja -ub 2048 -b 2048 --port 8080 --host 0.0.0.0 --n-cpu-moe 22


# RUN llama.cpp
GGML_CUDA_ENABLE_UNIFIED_MEMORY=1 ./build/bin/llama-server --model /srv/models/llama.gguf

llama-cli -m /media/hdd2/models/Lexi-Llama-3-8B-Uncensored_F16.gguf
llama-cli -m 

# Requirements - miniumn 
- GPU VRAM: 24 GB

- Easily run your model with one script.
- Open AI server Compatible
- Minimum dependencies


# Quick Start


#### install nvidia cuda. 

this is a must to run ai models

Easy install script for ubuntu 22 in the cuda installer dir else check nvidia official cuda install docs

```sh
cd cuda_installer
bash install_cuda.sh

# after reboot
bash cuda_post_install.sh
```
