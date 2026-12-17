# PC Remote Setup Guide

Welcome to **PC Remote**! This guide covers setting up the Android Termux client and the Windows host agent.

---

## 1. Windows Host Setup

1. Open PowerShell as Administrator on your Windows 11 PC.
2. Clone or copy this repository into `C:\Users\<YourUsername>\Desktop\pc-remote-project` (or any directory).
3. Run the installation script:
   ```powershell
   cd windows-host
   .\install.ps1
   ```
   *What this script does:*
   - Copies helper scripts (`gui.cmd`, `pc_chat_box.ps1`) to `C:\Windows\System32\`.
   - Registers background scheduled tasks (`PCAgent`, `PCStreamServer`, `HeadlessWorker`) so your remote agents start automatically.

---

## 2. Android Termux Client Setup

1. Open Termux on your Android device.
2. Clone or move the repository into your workspace.
3. Run the setup script to make all CLI tools executable and configure your environment:
   ```bash
   cd android-termux
   chmod +x pc pc-*
   cp pc-config.example.json pc-config.json
   ```
4. Edit `pc-config.json` with your PC's Tailscale IP and local hotspot IP.
5. Ensure your SSH private key (`~/.ssh/id_ed25519`) has correct permissions (`chmod 600 ~/.ssh/id_ed25519`).

---

## Architecture Flow

```mermaid
graph TD
    A[Android Termux / pc-remote] -->|1. Fast Local Wi-Fi ~2ms| B[Windows Host Agent :29555]
    A -->|2. Fallback Worldwide| C[Tailscale IP 100.76.65.63] --> B
    B --> D[Windows Session 1 GUI & Shell]
```
