# PC Remote (Termux Android ⇄ Windows 11 Dual-Routing Bridge)

**PC Remote** is an ultra-low-latency remote control, file transfer hub, streaming server, and automation bridge designed for controlling a Windows 11 PC seamlessly from an Android device via Termux (using local Wi-Fi / mobile hotspot or worldwide over Tailscale).

---

## Architecture & Features

1. **Dual-Route Auto-Discovery (`pc-remote`, `pc`):**
   - Automatically checks local Wi-Fi/Hotspot IP (`~2ms` latency) with instant auto-discovery.
   - Falls back seamlessly to a permanent Tailscale IP (`100.76.65.63`) for worldwide control over 4G/5G.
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

## License
MIT
