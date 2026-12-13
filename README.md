# Homebrew Tap for VAegis (`vantbhp/homebrew-vaegis`)

Official Homebrew tap for **VAegis Community** (`Apache-2.0`) — sovereign, air-gapped, read-only local security triage CLI, TUI, MCP server, and macOS Desktop preview.

## Install

### 1. Tap the Repository

```bash
brew tap vantbhp/vaegis
```

### 2. Install the VAegis Community CLI & TUI (`vaegis`)

```bash
# Release tag (once v1.0.0 is published)
brew install vaegis

# Or install directly from git HEAD (Strata-style source build with CPU ONNX Guard)
brew install --HEAD vantbhp/vaegis/vaegis
```

Verify installation:

```bash
vaegis --version
vaegis demo
vaegis doctor --plan
vaegis scan . --fail-on high
vaegis mcp
vaegis audit verify
vaegis inspect --json
vaegis inspect --ssh vaegis-ro@your-vps --json
vaegis watch --emit-systemd
```

### 3. Install VAegis Desktop for macOS (`vaegis-app`)

```bash
brew install --cask vaegis-app
```

#### Unsigned Community Preview — Gatekeeper Quarantine Notice

`VAegis.app` is currently published as an **unsigned Community Preview** (no Apple Developer ID notarization yet). Always verify the `.dmg` digest against the Ed25519-signed `SHA256SUMS-desktop` manifest published on GitHub Releases before removing quarantine:

```bash
shasum -a 256 -c SHA256SUMS-desktop --ignore-missing
xattr -dr com.apple.quarantine /Applications/VAegis.app
```

### 4. Strata-Style Build from Git (Zero Prebuilt Binaries)

For air-gapped or high-assurance macOS environments that prefer compiling directly from audited source:

```bash
# Build & install CLI from source (with native CPU ONNX Guard)
git clone https://github.com/vantbhp/vaegis.git
cd vaegis
cargo install --locked --features onnx-runtime --path crates/vaegis-lite

# Build macOS Desktop .dmg from source (requires Rust + Node 22 + pnpm 10)
cd apps/vaegis-desktop
pnpm install --frozen-lockfile
pnpm exec tauri build --bundles dmg
```

## Optional Open-Weight Community Models (Models Only — Zero Datasets)

- **VAegis-4B-Looped (`Apache-2.0`)**: https://huggingface.co/vantbhp/VAegis-4B-Looped
- **VAegis-Guard-Enterprise-NonCN-ONNX (`MIT`, `0 GB VRAM` CPU INT8)**: https://huggingface.co/vantbhp/VAegis-Guard-Enterprise-NonCN-ONNX

## Security Invariants

- **Read-Only & Air-Gapped (`NET TX: 0 B`)**: `vaegis` never mutates scanned repositories and makes zero outbound network calls during offline scanning or inference.
- **CVE-2026-15976 Enforcement**: Only `.safetensors`, `.gguf`, and `.onnx` model formats are accepted; pickle/PyTorch checkpoint extensions (`.bin`, `.pt`, `.pth`, `.ckpt`, `.pkl`, `.pickle`) are blocked.
- **Zero Commercial/Private Leakage**: This tap contains **only** Community Apache-2.0 formulas and casks.
