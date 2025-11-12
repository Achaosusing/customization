#!/bin/bash
echo ">>> Installing AI environment ..."
pip3 install --no-cache-dir --upgrade pip
pip3 install torch torchvision torchaudio flask gunicorn
echo ">>> AI environment setup complete."
