#!/bin/bash
echo ">>> Setting up Flask service ..."
mkdir -p /opt/ai-demo
cp -f /customization/flask_app/app.py /opt/ai-demo/

cat > /etc/systemd/system/flask-ai.service <<'EOF'
[Unit]
Description=Flask AI Inference Service
After=network.target

[Service]
Type=simple
WorkingDirectory=/opt/ai-demo
ExecStart=/usr/bin/python3 /opt/ai-demo/app.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

systemctl enable flask-ai.service
echo ">>> Flask service enabled."
