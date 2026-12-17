#!/data/data/com.termux/files/usr/bin/bash
# ==========================================
# PC Remote - Android Termux Setup Script
# ==========================================

echo "Setting up PC Remote Termux Client..."

# 1. Make all CLI tools executable
chmod +x pc pc-chat pc-clip pc-discover pc-dl pc-push pc-remote pc-stream

# 2. Copy config example if config doesn't exist
if [ ! -f "pc-config.json" ]; then
    cp pc-config.example.json pc-config.json
    echo "Created pc-config.json. Please edit it with your PC Tailscale/Hotspot IPs."
fi

echo "PC Remote Termux Client setup complete!"
echo "Run './pc-remote' or use your CLI shortcuts."
