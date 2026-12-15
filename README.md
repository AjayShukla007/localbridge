# LocalBridge Core

> **Zero-config folder sharing and 1-route HTTP/WebSocket proxy over Cloudflare edge tunnels with Quick-PIN protection (`$0`, no account required).**

[![Release](https://img.shields.io/github/v/release/AjayShukla007/localbridge?style=flat-square&color=blue)](https://github.com/AjayShukla007/localbridge/releases)
[![License](https://img.shields.io/badge/license-Proprietary%20Freeware-green?style=flat-square)](https://localbridge.theneritic.com/terms)
[![Platforms](https://img.shields.io/badge/platform-macOS%20%7C%20Linux%20%7C%20Windows-lightgrey?style=flat-square)]()
[![Architecture](https://img.shields.io/badge/arch-x64%20%7C%20ARM64%20%7C%20Apple%20Silicon-orange?style=flat-square)]()

LocalBridge Core is a single-binary CLI for sharing a local directory or exposing a local dev server/service over HTTPS in seconds — no router port forwarding, no accounts, and no API tokens required.

Need persistent background custom domains (`--domain --bg`), OAuth 2.1 Remote MCP on Cloudflare Workers (`--edge`), GPU concurrency queueing (`--max-concurrent`), or an E2EE `Noise_IK` private mesh (`lb mesh`)? The same installed CLI upgrades in place via `lb activate <YOUR_PRO_LICENSE_KEY>`.

```bash
# Share any folder from disk with a 4-digit Quick-PIN
$ lb . --pin

╔═══════════════════════════════════════════════════════════╗
║              Local Bridge - File Server                  ║
╠═══════════════════════════════════════════════════════════╣
║  Serving:  /Users/ajay/projects/frontend/dist             ║
║  Password: [✓] PIN: 4364                                  ║
║  Mode:     Read-Only (Safe)                               ║
║  Local:    http://localhost:8080                          ║
╚═══════════════════════════════════════════════════════════╝

[*] Starting Cloudflare tunnel...
[✓] Public URL ready: https://ocean-breeze-california.trycloudflare.com
[✓] 1-Click URL copied to clipboard: https://ocean-breeze-california.trycloudflare.com?pin=4364

# Or proxy a running local service (1 foreground route, Quick-PIN default)
$ lb proxy http://localhost:3000 --pin
```

---

## Install

### Package Managers

- **macOS & Linux (Homebrew)**:
  ```bash
  brew tap AjayShukla007/localbridge
  brew install localbridge
  ```
  Installs both `localbridge` and the `lb` alias.

- **Windows (Scoop)** *(Recommended)*:
  ```powershell
  # Via bucket
  scoop bucket add localbridge https://github.com/AjayShukla007/scoop-bucket
  scoop install localbridge

  # Or directly from the manifest URL
  scoop install https://raw.githubusercontent.com/AjayShukla007/localbridge/main/manifests/scoop/localbridge.json
  ```
  Installs both `localbridge` and the `lb` alias.

- **Windows (WinGet)**:
  ```powershell
  winget install TheNeritic.LocalBridge
  ```
  *Pending approval in `microsoft/winget-pkgs`. Installs `localbridge` only (WinGet portable packages support one command alias; use Scoop if you also want `lb`).*

### Standalone Binaries

Download standalone executables directly from [GitHub Releases](https://github.com/AjayShukla007/localbridge/releases/latest):

| Operating System | Architecture | Binary Asset |
| :--- | :--- | :--- |
| **macOS** | Apple Silicon (M1/M2/M3/M4) | `localbridge-core-darwin-arm64` |
| **macOS** | Intel (x86_64) | `localbridge-core-darwin-amd64` |
| **Windows** | 64-bit (x64) | `localbridge-core-windows-amd64.exe` |
| **Windows** | ARM64 (Surface / Copilot+) | `localbridge-core-windows-arm64.exe` |
| **Linux** | 64-bit (x86_64) | `localbridge-core-linux-amd64` |
| **Linux** | ARM64 (Raspberry Pi 4/5) | `localbridge-core-linux-arm64` |
| **Linux** | ARMv7 (32-bit Raspberry Pi) | `localbridge-core-linux-arm` |

> **Unsigned Binary Verification:** Direct downloads are not yet Authenticode/Apple notarized. Verify SHA-256 checksums against `checksums-core.txt` before running.
> - **Windows SmartScreen:** Click **More info** -> **Run anyway** (or run `Unblock-File .\localbridge-core-windows-amd64.exe`).
> - **macOS Gatekeeper:** Clear quarantine before first launch: `xattr -dr com.apple.quarantine ./localbridge-core-darwin-arm64`.

---

## 30-Second Quickstart

```bash
# 1. Instant share with automatic Quick-PIN (zero prompts)
lb . --pin

# 2. Interactive share (prompts to choose Quick-PIN [Default] or Public)
lb .

# 3. Share a specific folder
lb ./my-project --pin

# 4. Share publicly with no PIN protection
lb ./dist --public

# 5. Free 1-route foreground HTTP/WebSocket proxy sample
lb proxy 127.0.0.1:8080 --pin

# 6. Check system diagnostics and generate a redacted support report
lb doctor
lb doctor --report
```

---

## Live Demo: Remote MCP with Claude.ai (Pro)

One command wraps a local stdio MCP server (`C:\demo-mcp`) behind OAuth 2.1 + PKCE and a 4-digit local Approve PIN on your own `*.workers.dev` Cloudflare Worker, then executes live reads and writes from Claude.ai Connectors:

```powershell
lb proxy up mcp --cmd "npx -y @modelcontextprotocol/server-filesystem C:\demo-mcp" --edge
```

![LocalBridge Pro Remote MCP Demo with Claude.ai](assets/demos/demo-claude-mcp.gif)

See the [Remote MCP docs](https://localbridge.theneritic.com/docs/mcp) or [LocalBridge Pro overview](https://localbridge.theneritic.com/features/pro).

---

## The Recipient Experience

When you share an `lb .` link, the recipient opens a secure, responsive web explorer in their desktop or mobile browser.

### Interactive Folder Explorer
Recipients can navigate subdirectories, inspect file sizes and modification dates, and download individual files or the entire folder as a single `.zip` archive:

![LocalBridge Folder Explorer Interface](assets/previews/folder_preview.png)

### Inline Media & Document Previews
LocalBridge automatically renders live previews directly in the browser without requiring external viewers:
- **Images**: PNG, JPEG, SVG, WebP, GIF with full-resolution zoom.
- **Documents & Code**: Markdown (GFM), syntax-highlighted source code, and PDF documents.
- **Video & Audio**: Hardware-accelerated streaming for MP4, WebM, and MP3 files.

![LocalBridge Inline Media Preview](assets/previews/image_preview1.png)

---

## Why LocalBridge Core Exists

Sharing local directories or testing a local endpoint across devices should not require router port forwarding, dynamic DNS, or uploading files to third-party servers. LocalBridge Core is provided as an **unmetered, zero-telemetry community utility** for interactive foreground folder sharing and single-route foreground HTTP/WebSocket proxying.

Core is funded sustainably by **one-time perpetual commercial licenses** (12 months of continuous CLI updates via `lb upgrade`, 14-day refund policy, and perpetual offline Ed25519 verification after the refund window — no monthly tunnel rent or vendor lock-in):
- **[LocalBridge Share](https://localbridge.theneritic.com/products):** `$14.99` Personal (3 devices) / `$28.99` Team (10 devices) — adds persistent background folder shares (`--bg`), custom Cloudflare domains (`--domain`), embedded Web UI (`lb ui`), saved profiles (`lb profile`), `.lbshare` project configs, custom passwords, and uncapped ZIP exports.
- **[LocalBridge Pro](https://localbridge.theneritic.com/features/pro):** `$34.99` Personal (3 devices) / `$69.99` Team (25 devices) — includes all Share capabilities plus the multi-route L7 AI/API proxy (`lb proxy up`, `--preset webui/api/webhook/search`), GPU OOM Shield (`--max-concurrent`), OAuth 2.1 + PKCE Remote MCP Workers (`--edge`, zero Node.js), X25519 `Noise_IK` E2EE private mesh (`lb mesh`), and `lb cf` Cloudflare automation (`lb cf init --manual` zero-credential export).

---

## Core vs. Share vs. Pro

LocalBridge Core is `$0` for individual and commercial foreground use. When you need persistent custom domains or AI/MCP/mesh infrastructure on your own Cloudflare account, upgrade the installed binary in place:

| Capability | Core (`$0`) | Share (`$14.99 / $28.99`) | Pro (`$34.99 / $69.99`) |
| :--- | :---: | :---: | :---: |
| **Account-Free Quick Tunnels & `--lan`** | Foreground | Unlimited | Unlimited |
| **Quick-PIN & Public Share Modes** | Yes | Yes | Yes |
| **Folder ZIP Downloads** | Up to 1 GB per ZIP | Uncapped (configurable) | Uncapped (configurable) |
| **Foreground HTTP/WS Proxy (`lb proxy <target>`)** | 1-route sample | 1-route sample | Multi-route L7 (`<1ms` hot-swap) |
| **Background Daemons (`--bg`) & Custom `--domain`** | — | Folder shares | Folder shares + Proxy + Mesh |
| **Web Dashboard (`lb ui`), Profiles, `.lbshare`** | — | Yes | Yes |
| **AI/GPU OOM Shield (`--max-concurrent`) & SSE Keepalives** | — | — | Yes (`--domain` / `--edge` / `--lan`) |
| **OAuth 2.1 + PKCE Remote MCP (`--cmd` / HTTP on `--edge`)** | — | — | Yes (zero Node.js / Wrangler) |
| **Local Webhook Sig Verification (`--preset webhook`)** | — | — | Stripe, GitHub, Gumroad, HMAC |
| **E2EE `Noise_IK` Mesh (`lb mesh`) & `lb cf` Automation** | — | — | Yes (`lb cf init --manual` included) |
| **Device Limit & Terms** | Unlimited personal | `3` Personal / `10` Team · Perpetual v2.x | `3` Personal / `25` Team · Perpetual v2.x |

### Upgrading In Place
Already running LocalBridge Core? When you purchase Share or Pro, unlock your edition in place without re-configuring PATH:

```bash
# Fresh activation from Core
lb activate <YOUR_LICENSE_KEY>

# Swapping an existing Share license to Pro
lb activate <YOUR_PRO_LICENSE_KEY> --replace
```

Core downloads the matching edition binary over HTTPS, verifies its SHA-256 checksum, and updates your `localbridge` / `lb` binary directly (including Homebrew, Scoop, and WinGet Core installs — open a new terminal if your shell caches the old shim path). Use `lb upgrade` afterward for licensed updates; `brew upgrade` / `scoop update` are only needed to update Core itself.

---

## Security, Trust & Architecture

- **Proprietary Closed-Source Transparency:** LocalBridge binaries are closed-source proprietary software. Every binary hash is published in `checksums-core.txt` and on [`/proof#verify`](https://localbridge.theneritic.com/proof#verify) for pre-execution verification.
- **Zero-Credential Cloudflare Auditability (Pro):** Never want to give a binary your Cloudflare API token? `lb cf init --manual` exports 100% of the generated `cloudflared` YAML and `ztap-worker.mjs` source to `./localbridge-export` so you can inspect every line and deploy manually.
- **No Open Ports & Zero Telemetry:** Uses outbound Cloudflare tunnels. Core does not collect telemetry, emails, or user identities; licensed editions verify offline via Ed25519 after the 14-day refund window.
- **Local Host PIN Validation & High-Risk Guardrail:** Quick-PINs are generated and checked locally on your host. In `lb proxy`, a sub-200ms probe refuses unauthenticated `--public` exposure on fingerprinted AI/database services (Ollama, ComfyUI, Postgres, Redis) unless `--unsafe-allow-public` is passed explicitly.
- **Sandboxed File Serving:** Strict directory-jail enforcement prevents path traversal attacks (`../`) and respects `.lbignore` masking.

---

## Bug Reports & Community Support

Found a bug or have a suggestion? Open an issue in our [GitHub Issue Tracker](https://github.com/AjayShukla007/localbridge/issues).

If LocalBridge Core saves you time, please star ⭐ the repository on GitHub to support this free Core CLI.

---

## License

LocalBridge Core is distributed as free-to-use software by The Neritic. See [Terms of Service](https://localbridge.theneritic.com/terms) for details.
