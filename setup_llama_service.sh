#!/bin/bash

# ==========================================
# Configuration
# ==========================================
SERVICE_NAME="llama-server"
USER_NAME="gpt"
GROUP_NAME="gpt"

# Paths provided in your request
BINARY_PATH="/home/gpt/ai_project/llama_loader/llama.cpp/build/bin/llama-server"
MODEL_PATH="/home/gpt/ai_project/llama_loader/ai_models/gpt-oss-20b-mxfp4.gguf"
WORK_DIR="/home/gpt/ai_project/llama_loader/"

# Systemd file location
SERVICE_FILE="/etc/systemd/system/${SERVICE_NAME}.service"

# ==========================================
# Validation
# ==========================================

# Ensure script is run as root
if [ "$EUID" -ne 0 ]; then
  echo "Error: Please run this script as root (use sudo)."
  exit 1
fi

# Ensure the binary actually exists
if [ ! -f "$BINARY_PATH" ]; then
  echo "Error: Binary not found at $BINARY_PATH"
  exit 1
fi

# ==========================================
# Create Service File
# ==========================================

echo "Creating systemd service file at ${SERVICE_FILE}..."

cat <<EOF > "$SERVICE_FILE"
[Unit]
Description=Llama.cpp AI Server Production Service
After=network.target

[Service]
# Security: Run as specific user
User=${USER_NAME}
Group=${GROUP_NAME}
WorkingDirectory=${WORK_DIR}

# Execution Command
ExecStart=${BINARY_PATH} \\
    -m ${MODEL_PATH} \\
    --ctx-size 0 \\
    --jinja \\
    -ub 2048 \\
    -b 2048 \\
    --port 8080 \\
    --host 0.0.0.0 --n-cpu-moe 22

# Restart Policy
Restart=always
RestartSec=5

# Logging
StandardOutput=journal
StandardError=journal
SyslogIdentifier=${SERVICE_NAME}

[Install]
WantedBy=multi-user.target
EOF

# ==========================================
# Enable and Start
# ==========================================

echo "Reloading systemd daemon..."
systemctl daemon-reload

echo "Enabling service to start on boot..."
systemctl enable "$SERVICE_NAME"

echo "Starting service..."
# We use restart here so the script works even if the service was already running
systemctl restart "$SERVICE_NAME"

echo "----------------------------------------------------"
echo "Setup Complete."
echo "You can view logs using: sudo journalctl -u $SERVICE_NAME -f"
echo "Current Status:"
echo "----------------------------------------------------"

systemctl status "$SERVICE_NAME" --no-pager
