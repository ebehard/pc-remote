# PC Remote (Termux Android ⇄ Windows 11 Dual-Routing Bridge)

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Platform: Android Termux & Windows 11](https://img.shields.io/badge/Platform-Android%20Termux%20%7C%20Windows%2011-blue.svg)](https://github.com/ebehard/pc-remote)
[![Tailscale: Enabled](https://img.shields.io/badge/Tailscale-Supported-orange.svg)](https://tailscale.com)

**PC Remote** is an ultra-low-latency remote control, file transfer hub, streaming server, and automation bridge designed for controlling a Windows 11 PC seamlessly from an Android device via Termux (using local Wi-Fi / mobile hotspot or worldwide over Tailscale).

---

## Architecture & Data Flow

```mermaid
graph TD
    A[Android Termux / pc-remote] -->|1. Fast Local Wi-Fi ~2ms| B[Windows Host Agent :29555]
    A -->|2. Fallback Worldwide| C[Tailscale IP 100.76.65.63] --> B
    B --> D[Windows Session 1 GUI & Shell]
```

1. **Dual-Route Auto-Discovery (`pc-remote`, `pc`):**
   - Automatically checks local Wi-Fi/Hotspot IP (`~2ms` latency) with instant auto-discovery.
   - Falls back seamlessly to a permanent Tailscale IP for worldwide control over 4G/5G.
2. **Touch Web Remote (`http://127.0.0.1:8080`):**
   - Real-time Session 1 touchpad, volume/media controls, 1-tap PIN unlock, unified keyboard, and live desktop screen peek (`/api/screen`).
3. **Two-Way File Transfer & Clipboard Hub (`pc-push`, `pc-clip`):**
   - Share sheet integration for instant file uploads from Android to PC.
   - Two-way clipboard synchronization between phone and desktop.
4. **Headless Downloader & Streamer (`pc-dl`, `pc-stream`):**
   - Background downloads on PC (`aria2c` / `yt-dlp`).
   - High-speed media streaming server on port `8888` for playing movies directly from PC to phone via VLC.
5. **Interactive Phone-to-PC Chat (`pc-chat`):**
   - Send interactive desktop popup prompts to the PC screen and receive typed replies back on your phone.

---

## Project Structure

- `android-termux/` — Contains Termux CLI tools and Python web server scripts (`pc-remote`, `pc`, `pc-clip`, `pc-dl`, `pc-stream`, `pc-push`, etc.).
- `windows-host/` — Companion PowerShell scripts, background agents, and stream servers (`pc_agent.exe`, `pc_stream_server.py`, `pc_worker.ps1`).

---

## Troubleshooting & FAQ

- **Tailscale Connection Drop:** Ensure Tailscale is running on both your Android device and Windows PC. If unreachable, update `tailscale_ip` in `pc-config.json`.
- **PowerShell Execution Policy Error:** Run PowerShell as Administrator and execute:
  ```powershell
  Set-ExecutionPolicy Unrestricted -Scope CurrentUser -Force
  ```
- **SSH Key Permissions (Termux):** Ensure your private key has correct restrictive permissions:
  ```bash
  chmod 600 ~/.ssh/id_ed25519
  ```

---

## Contributing

Contributions are welcome! Feel free to open issues or submit pull requests for any enhancements, bug fixes, or new automation scripts.

---

## License
[MIT](LICENSE)
